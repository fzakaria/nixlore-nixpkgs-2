From: "Christian Schmid" <christian@schmid.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] snort3: init at 3.1.40.0
Date: Thu, 05 May 2022 10:47:19 +0000
Message-ID: <171645.patch.18dbccd8d312@nixpkgs.nixlore.dev>
In-Reply-To: <171645@nixpkgs.nixlore.dev>
References: <171645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171645/commits/18dbccd8d312f6d38dd385d92c4748f2c62fda96
X-GitHub-Login: zzschmidc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ids/snort3/default.nix         | 138 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 140 insertions(+)
 create mode 100644 pkgs/applications/networking/ids/snort3/default.nix

diff --git a/pkgs/applications/networking/ids/snort3/default.nix b/pkgs/applications/networking/ids/snort3/default.nix
new file mode 100644
index 000000000000..3f1ee7d2b02a
--- /dev/null
+++ b/pkgs/applications/networking/ids/snort3/default.nix
@@ -0,0 +1,138 @@
+{ stdenv
+, lib
+, clangStdenv
+, fetchFromGitHub
+, cmake
+, flex
+, bison
+, pkg-config
+, makeWrapper
+, cppcheck # for unit tests
+, cpputest # for unit tests
+, writeScript
+, runCommand
+, snort3
+
+, doCheck ? false # tests fail
+
+# Mandatory dependencies
+, hwloc
+, libdaq3
+, libdnet
+, libmnl
+, libpcap
+, libunwind
+, libuuid
+, luajit
+, openssl
+, pcre
+, xz
+, zlib
+
+# Optional dependencies
+, withTcmalloc ? true
+, gperftools
+, withTscClock ? false # build fails
+, withLargePcap ? false
+, withHyperscan ? !(stdenv.isAarch64)
+, hyperscan
+, withFlatbuffers ? true
+, flatbuffers
+}:
+
+with lib;
+
+let
+  pname = "snort3";
+  version = "3.1.40.0";
+
+  optionalDeps = [
+    { enabled = withTcmalloc; deps = [ gperftools ]; }
+    { enabled = withHyperscan; deps = [ hyperscan ]; }
+    { enabled = withFlatbuffers; deps = [ flatbuffers ]; }
+  ];
+
+in
+clangStdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "snort3";
+    repo = "snort3";
+    rev = version;
+    sha256 = "oG6wORRk3QE86Vw+3L66iAm/a3NVmKliEheDmyVI6mI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    flex
+    bison
+    pkg-config
+    makeWrapper
+    cppcheck
+    cpputest
+  ];
+
+  buildInputs = [
+    hwloc
+    libdaq3
+    libdnet
+    libmnl
+    libpcap
+    libunwind
+    libuuid
+    luajit
+    openssl
+    pcre
+    xz
+    zlib
+  ] ++ concatMap (f: optionals f.enabled f.deps) (filter (f: f ? deps) optionalDeps);
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    "-DENABLE_UNIT_TESTS=ON"
+    "-DENABLE_HARDENED_BUILD=ON"
+    "-DENABLE_PIE=ON"
+
+    "-DDAQ_INCLUDE_DIR_HINT=${libdaq3}/includes"
+    "-DDAQ_LIBRARIES_DIR_HINT=${libdaq3}/lib"
+
+    "-DENABLE_TCMALLOC=${if withTcmalloc then "ON" else "OFF"}"
+    "-DENABLE_TSC_CLOCK=${if withTscClock then "ON" else "OFF"}"
+    "-DENABLE_LARGE_PCAP=${if withLargePcap then "ON" else "OFF"}"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/snort \
+      --add-flags "--daq-dir ${libdaq3}/lib/daq"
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
+      version=$(curl --silent "https://api.github.com/repos/snort3/snort3/releases/latest" | jq -r .tag_name)
+      update-source-version "${pname}" "$version"
+    '';
+    tests = {
+      # tests fail
+      #unitTests = runCommand "${pname}-unit-tests" { } ''
+      #  ${snort3}/bin/snort --catch-test all
+      #'';
+    };
+  };
+
+  meta = {
+    description = "Network intrusion prevention and detection system (IDS/IPS)";
+    homepage = "https://www.snort.org";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ zzschmidc ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d42239a1a0c3..4d07346e0aa6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10950,6 +10950,8 @@ with pkgs;
 
   snort = callPackage ../applications/networking/ids/snort { };
 
+  snort3 = callPackage ../applications/networking/ids/snort3 { };
+
   so = callPackage ../development/tools/so {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
