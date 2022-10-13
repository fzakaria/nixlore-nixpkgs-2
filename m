From: "Krzysztof Nazarewski" <3494992+nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxhw-edid-fetcher: init
Date: Thu, 13 Oct 2022 13:47:09 +0000
Message-ID: <195815.patch.4f6d02db696d@nixpkgs.nixlore.dev>
In-Reply-To: <195815@nixpkgs.nixlore.dev>
References: <195815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195815/commits/4f6d02db696d8a46bf4d52c7e9326361325189d1
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows fetching and building known good EDID configs for
 large number of displays from https://github.com/linuxhw/EDID
---
 .../misc/linuxhw-edid-fetcher/default.nix     | 65 ++++++++++++++++
 .../linuxhw-edid-fetcher.sh                   | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 144 insertions(+)
 create mode 100644 pkgs/tools/misc/linuxhw-edid-fetcher/default.nix
 create mode 100755 pkgs/tools/misc/linuxhw-edid-fetcher/linuxhw-edid-fetcher.sh

diff --git a/pkgs/tools/misc/linuxhw-edid-fetcher/default.nix b/pkgs/tools/misc/linuxhw-edid-fetcher/default.nix
new file mode 100644
index 000000000000..b5a4e2f0b258
--- /dev/null
+++ b/pkgs/tools/misc/linuxhw-edid-fetcher/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, coreutils
+, fetchFromGitHub
+, gawk
+, stdenv
+, unixtools
+, writeShellApplication
+, displays ? { } # { PG278Q_2014 = [ "PG278Q" "2014" ]; }
+}:
+
+# Usage:
+#   let
+#     edids = (linuxhw-edid-generator.override {
+#       displays = {
+#         PG278Q_2014 = [ "PG278Q" "2014" ];
+#       };
+#     });
+#   in
+#     "${edids}/lib/firmware/edid/PG278Q_2014.bin";
+let
+  revision = "228fea5d89782402dd7f84a459df7f5248573b10";
+
+  src = fetchFromGitHub {
+    owner = "linuxhw";
+    repo = "EDID";
+    rev = revision;
+    sha256 = "sha256-HFyu/WFKGLxL1iz6wqOREpXME1PK1xcxx0ewdhf8Eac=";
+  };
+
+  fetcher = writeShellApplication {
+    name = "linuxhw-edid-fetcher";
+    runtimeInputs = [ gawk coreutils unixtools.xxd ];
+    text = ''
+      cd '${src}'
+      ${builtins.readFile ./linuxhw-edid-fetcher.sh}
+    '';
+  };
+
+  bin = "${fetcher}/bin/linuxhw-edid-fetcher";
+in
+stdenv.mkDerivation {
+  pname = "linuxhw-edid-fetcher";
+  version = revision;
+  inherit src;
+
+  configurePhase = lib.pipe displays [
+    (lib.mapAttrsToList (name: patterns: "${bin} ${lib.escapeShellArgs patterns} > '${name}.bin'"))
+    (lines: [ "set -x" ] ++ lines ++ [ "set +x" ])
+    (builtins.concatStringsSep "\n")
+  ];
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    ln -s "${bin}" "$out/bin"
+    install -Dm 444 *.bin -t "$out/lib/firmware/edid"
+  '';
+
+  meta = {
+    description = "Fetcher for EDID binaries from Linux Hardware Project's EDID repository";
+    homepage = "https://github.com/linuxhw/EDID";
+    license = lib.licenses.cc-by-40;
+    maintainers = with lib.maintainers; [ nazarewk ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/tools/misc/linuxhw-edid-fetcher/linuxhw-edid-fetcher.sh b/pkgs/tools/misc/linuxhw-edid-fetcher/linuxhw-edid-fetcher.sh
new file mode 100755
index 000000000000..ff24399f9e72
--- /dev/null
+++ b/pkgs/tools/misc/linuxhw-edid-fetcher/linuxhw-edid-fetcher.sh
@@ -0,0 +1,77 @@
+#!/usr/bin/env bash
+set -eEuo pipefail
+test -z "${DEBUG:-}" || set -x
+
+usage() {
+  cat <<'EOF'
+Example usage:
+  linuxhw-get-edid-bin PG278Q 2014 >edid.bin
+  edid-decode <edid.bin
+  parse-edid <edid.bin
+  cat edid.bin >/sys/kernel/debug/dri/0/DP-1/edid_override
+EOF
+}
+
+print() {
+  # shellcheck disable=SC2059
+  printf "${1}\n" "${@:2}"
+}
+
+log() {
+  print "${@}" >&2
+}
+
+find_displays() {
+  local script=(
+    "BEGIN { IGNORECASE=1 }"
+    "/${1}/"
+  )
+
+  for pattern in "${@:2}"; do
+    script+=('&&' "/${pattern}/")
+  done
+  cat {Analog,Digital}Display.md | awk "${script[*]}"
+}
+
+to_edid() {
+  if ! test -e "$1"; then
+    log "$1 does not exist"
+    return 1
+  fi
+
+  # https://github.com/linuxhw/EDID/blob/228fea5d89782402dd7f84a459df7f5248573b10/README.md#L42-L42
+  grep -E '^([a-f0-9]{32}|[a-f0-9 ]{47})$' <"$1" | tr -d '[:space:]' | xxd -r -p
+}
+
+extract_path() {
+  awk '{ gsub(/^.+]\(</, ""); gsub(/>).+/, ""); print }'
+}
+
+main() {
+  test $# -gt 0 || usage
+
+  log "running in $PWD"
+
+  readarray -t lines < <(find_displays "${@}")
+  case "${#lines[@]}" in
+  0)
+    log "No matches, try broader patterns?"
+    exit 1
+    ;;
+  1)
+    log "%s" "${lines[@]}"
+    log "Found exactly one pattern, continuing..."
+    ;;
+  *)
+    log "Matched entries:"
+    log "%s" "${lines[@]}"
+    log ""
+    log "More than one match, try more specific patterns?"
+    exit 2
+    ;;
+  esac
+
+  to_edid "$(extract_path <<<"${lines[0]}")"
+}
+
+main "$@"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc178cfc73e7..838aca9a9eba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5985,6 +5985,8 @@ with pkgs;
 
   edid-generator = callPackage ../tools/misc/edid-generator { };
 
+  linuxhw-edid-fetcher = callPackage ../tools/misc/linuxhw-edid-fetcher { };
+
   edir = callPackage ../tools/misc/edir { };
 
   editres = callPackage ../tools/graphics/editres { };
