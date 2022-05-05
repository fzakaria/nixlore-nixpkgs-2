From: "Christian Schmid" <christian@schmid.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libdaq3: init at 3.0.9
Date: Thu, 05 May 2022 10:47:18 +0000
Message-ID: <171645.patch.1f3492c51a6d@nixpkgs.nixlore.dev>
In-Reply-To: <171645@nixpkgs.nixlore.dev>
References: <171645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171645/commits/1f3492c51a6d61d1f9cb66c7dccf5d8165c942b6
X-GitHub-Login: zzschmidc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ids/libdaq3/default.nix        | 92 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/applications/networking/ids/libdaq3/default.nix

diff --git a/pkgs/applications/networking/ids/libdaq3/default.nix b/pkgs/applications/networking/ids/libdaq3/default.nix
new file mode 100644
index 000000000000..b4ee3935d8bb
--- /dev/null
+++ b/pkgs/applications/networking/ids/libdaq3/default.nix
@@ -0,0 +1,92 @@
+{ lib
+, clangStdenv
+, fetchFromGitHub
+, autoreconfHook
+, flex
+, bison
+, pkg-config
+, cmocka
+, file
+, writeScript
+
+, doCheck ? false # tests fail
+
+# Optional dependencies
+, withPcap ? true
+, libpcap
+, withNfq ? true
+, libmnl
+, libnfnetlink
+, libnetfilter_queue
+}:
+
+with lib;
+
+let
+  pname = "libdaq3";
+  version = "v3.0.9";
+
+  optionalDeps = [
+    { enabled = withPcap; deps = [ libpcap ]; } # modules: pcap, bpf, dump
+    { enabled = withNfq; deps = [ libmnl libnfnetlink libnetfilter_queue ]; } # modules: nfq
+  ];
+in
+clangStdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "snort3";
+    repo = "libdaq";
+    rev = version;
+    sha256 = "Vol0Qd6xtep7nZNwZbJyWvPv25XFiJOlxZ7MJVa+VA4=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    flex
+    bison
+    pkg-config
+  ];
+
+  checkInputs = [
+    cmocka
+  ];
+
+  buildInputs = concatMap (f: optionals f.enabled f.deps) (filter (f: f ? deps) optionalDeps);
+
+  preConfigure = ''
+    patchShebangs ./configure
+    substituteInPlace ./configure \
+      --replace "/usr/bin/file" "${file}/bin/file"
+  '';
+
+  preAutoreconf = "./bootstrap";
+
+  enableParallelBuilding = true;
+
+  fixupPhase = ''
+    patchelf $out/bin/daqtest-static
+  '';
+
+  inherit doCheck;
+
+  passthru = {
+    updateScript = writeScript "update.sh" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl jq common-updater-scripts
+
+      set -euo pipefail
+
+      version=$(curl --silent "https://api.github.com/repos/snort3/libdaq/releases/latest" | jq -r .tag_name)
+      update-source-version "${pname}" "$version"
+    '';
+  };
+
+  meta = {
+    description = "Data AcQuisition library (DAQ), for packet I/O";
+    homepage = "https://www.snort.org";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ zzschmidc ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82f2c598389e..d42239a1a0c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19176,6 +19176,8 @@ with pkgs;
 
   libdaemon = callPackage ../development/libraries/libdaemon { };
 
+  libdaq3 = callPackage ../applications/networking/ids/libdaq3 { };
+
   libdatrie = callPackage ../development/libraries/libdatrie { };
 
   libdazzle = callPackage ../development/libraries/libdazzle { };
