From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvs-studio: init at 7.33.85330.89
Date: Tue, 03 Oct 2023 15:42:13 +0000
Message-ID: <258817.patch.b4815cca25ae@nixpkgs.nixlore.dev>
In-Reply-To: <258817@nixpkgs.nixlore.dev>
References: <258817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258817/commits/b4815cca25ae4517a4d527dc65ff9f07fd6440cc
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvs-studio/package.nix | 70 ++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/pv/pvs-studio/package.nix

diff --git a/pkgs/by-name/pv/pvs-studio/package.nix b/pkgs/by-name/pv/pvs-studio/package.nix
new file mode 100644
index 000000000000..0d5144056f87
--- /dev/null
+++ b/pkgs/by-name/pv/pvs-studio/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+
+  makeWrapper,
+  perl,
+  strace,
+
+  testers,
+  pvs-studio,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pvs-studio";
+  version = "7.33.85330.89";
+
+  src =
+    let
+      system = stdenv.hostPlatform.system;
+      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+    in
+    fetchzip {
+      url = selectSystem {
+        x86_64-darwin = "https://web.archive.org/web/20241115155106/https://cdn.pvs-studio.com/pvs-studio-7.33.85330.89-macos.tgz";
+        x86_64-linux = "https://web.archive.org/web/20241115155538/https://cdn.pvs-studio.com/pvs-studio-7.33.85330.89-x86_64.tgz";
+      };
+      hash = selectSystem {
+        x86_64-darwin = "sha256-jhfW+uBexzYzzf3JVqRYqtDjE5+OoT3RcuRPJEOEs18=";
+        x86_64-linux = "sha256-rJQc8B2B7J0bcEI00auwIO/4PH2YMkuzSK/OyAnhdBA=";
+      };
+    };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeRuntimeInputs = lib.makeBinPath [
+    perl
+    strace
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 0755 bin/* -t $out/bin
+    install -D -m 0644 etc/bash_completion.d/* -t $out/etc/bash_completion.d
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/pvs-studio-analyzer" \
+      --prefix PATH ":" ${nativeRuntimeInputs}
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion { package = pvs-studio; };
+  };
+
+  meta = {
+    description = "Static analyzer for C and C++";
+    homepage = "https://pvs-studio.com/en/pvs-studio";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = [
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ paveloom ];
+  };
+}
