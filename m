From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nftables: extend meta & added tests
Date: Fri, 08 Oct 2021 15:48:15 +0000
Message-ID: <140994.patch.ec40b49dbbcc@nixpkgs.nixlore.dev>
In-Reply-To: <140994@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994/commits/ec40b49dbbcc2f755adcde9db6c640eb40f24ebd
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/nftables.nix                    | 52 +++++++++++++++++++++
 pkgs/os-specific/linux/nftables/default.nix | 13 ++----
 3 files changed, 58 insertions(+), 8 deletions(-)
 create mode 100644 nixos/tests/nftables.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9716e7960223..45a65ca8c879 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -300,6 +300,7 @@ in
   # TODO: Test nfsv3 + Kerberos
   nfs3 = handleTest ./nfs { version = 3; };
   nfs4 = handleTest ./nfs { version = 4; };
+  nftables = handleTest ./nftables.nix {};
   nghttpx = handleTest ./nghttpx.nix {};
   nginx = handleTest ./nginx.nix {};
   nginx-auth = handleTest ./nginx-auth.nix {};
diff --git a/nixos/tests/nftables.nix b/nixos/tests/nftables.nix
new file mode 100644
index 000000000000..fab2ff9f1ac5
--- /dev/null
+++ b/nixos/tests/nftables.nix
@@ -0,0 +1,52 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+  let
+    inherit (pkgs) nftables runCommand writeShellScriptBin;
+
+    patchBash = writeShellScriptBin "patchBash" ''
+      sed -i '1s|.*|#!/usr/bin/env bash|' $1
+    '';
+    tests = runCommand "patched tests" { } ''
+      cp -r ${nftables.src}/tests/shell ./tests
+
+      find tests -not -name "*.*" \
+        -exec chmod a+w '{}' \; \
+        -exec ${patchBash}/bin/patchBash '{}' \;
+
+      find tests -name "*.sh" \
+        -exec chmod a+w '{}' \; \
+        -exec ${patchBash}/bin/patchBash '{}' \;
+
+      mkdir -p $out/
+      cp -R tests/. $out
+    '';
+  in {
+    name = "nftables";
+
+    machine = { config, ... }: {
+
+      /* 6 tests fail with the current kernel
+         vm-test-run-nftables> machine # W: [FAILED]     ././testcases/maps/0011vmap_0: got 1
+         vm-test-run-nftables> machine # W: [DUMP FAIL]  ././testcases/nft-f/0025empty_dynset_0: dump diff detected
+         vm-test-run-nftables> machine # W: [FAILED]     ././testcases/sets/0059set_update_multistmt_0: got 1
+         vm-test-run-nftables> machine # W: [FAILED]     ././testcases/sets/0060set_multistmt_0: got 1
+         vm-test-run-nftables> machine # W: [FAILED]     ././testcases/sets/0063set_catchall_0: got 1
+         vm-test-run-nftables> machine # W: [FAILED]     ././testcases/sets/0064map_catchall_0: got 1
+      */
+      boot.kernelPackages = pkgs.linuxPackages_latest;
+
+      networking.firewall.enable = false;
+      networking.nftables.enable = true;
+
+      # This cannot be empty when enabling nftables but it has no effect on the tests
+      networking.nftables.ruleset = "";
+
+      environment.variables = { NFT = "${nftables}/bin/nft"; };
+
+      boot.kernelModules = [ "br_netfilter" ];
+    };
+
+    testScript = ''
+      machine.succeed("cp -r ${tests} ~/tests")
+      machine.succeed("cd ~/tests && ./run-tests.sh -v")
+    '';
+  })
diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index f2abcb65b180..fcba18e5efa1 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -1,7 +1,8 @@
-{ lib, stdenv, fetchurl, pkg-config, bison, file, flex
+{ lib, stdenv, pkg-config, bison, file, flex
 , asciidoc, libxslt, findXMLCatalogs, docbook_xml_dtd_45, docbook_xsl
 , libmnl, libnftnl, libpcap
 , gmp, jansson, readline
+, fetchzip, nixosTests
 , withDebugSymbols ? false
 , withPython ? false , python3
 , withXtables ? false , iptables
@@ -13,9 +14,9 @@ stdenv.mkDerivation rec {
   version = "1.0.0";
   pname = "nftables";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://netfilter.org/projects/nftables/files/${pname}-${version}.tar.bz2";
-    sha256 = "1x25zs2czmn14mmq1nqi4zibsvh04vqjbx5lxj42nylnmxym9gsq";
+    sha256 = "0h696szcgwzxlvwim5m5wi32jxi8fs20636yz01pmi175mpf6vsq";
   };
 
   nativeBuildInputs = [
@@ -40,11 +41,7 @@ stdenv.mkDerivation rec {
     ++ optional withPython "--enable-python"
     ++ optional withXtables "--with-xtables";
 
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    $out/bin/${meta.mainProgram} --help > /dev/null
-  '';
+  passthru.tests = nixosTests.nftables;
 
   meta = {
     description = "The project that aims to replace the existing {ip,ip6,arp,eb}tables framework";
