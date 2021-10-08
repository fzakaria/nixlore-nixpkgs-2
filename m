From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] iptables: extend meta & added test
Date: Fri, 08 Oct 2021 15:48:14 +0000
Message-ID: <140994.patch.4917dab8ceb6@nixpkgs.nixlore.dev>
In-Reply-To: <140994@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994/commits/4917dab8ceb61006e4cedde851b86e610d9d2807
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/iptables.nix                    | 14 ++++++++++++++
 pkgs/os-specific/linux/iptables/default.nix | 20 ++++++++++++++++----
 3 files changed, 31 insertions(+), 4 deletions(-)
 create mode 100644 nixos/tests/iptables.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8d95df53a5d1..9716e7960223 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -200,6 +200,7 @@ in
   installer = handleTest ./installer.nix {};
   iodine = handleTest ./iodine.nix {};
   ipfs = handleTest ./ipfs.nix {};
+  iptables = handleTest ./iptables.nix {};
   ipv6 = handleTest ./ipv6.nix {};
   iscsi-root = handleTest ./iscsi-root.nix {};
   jackett = handleTest ./jackett.nix {};
diff --git a/nixos/tests/iptables.nix b/nixos/tests/iptables.nix
new file mode 100644
index 000000000000..3b4b3fae726b
--- /dev/null
+++ b/nixos/tests/iptables.nix
@@ -0,0 +1,14 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+let
+  inherit (pkgs) iptables python3;
+in
+{
+  name = "iptables";
+
+  machine = { ... }: { };
+
+  testScript = ''
+    machine.succeed("cp -r ${iptables.src} ~/src")
+    machine.succeed("cd ~/src && ${python3}/bin/python ~/src/iptables-test.py")
+  '';
+})
diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
index fe0e82c4a8e6..790fc3c5e016 100644
--- a/pkgs/os-specific/linux/iptables/default.nix
+++ b/pkgs/os-specific/linux/iptables/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchurl, pkg-config, pruneLibtoolFiles, flex, bison
+{ lib, stdenv, pkg-config, pruneLibtoolFiles, flex, bison
 , libmnl, libnetfilter_conntrack, libnfnetlink, libnftnl, libpcap
-, nftablesCompat ? false
+, fetchzip, nixosTests, nftablesCompat ? false
 }:
 
 with lib;
@@ -9,9 +9,9 @@ stdenv.mkDerivation rec {
   version = "1.8.7";
   pname = "iptables";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://www.netfilter.org/projects/${pname}/files/${pname}-${version}.tar.bz2";
-    sha256 = "1w6qx3sxzkv80shk21f63rq41c84irpx68k62m2cv629n1mwj2f1";
+    sha256 = "hH7fDPyFAICI1LUNhB9H4di5S/7n+u8vLKb/aMb/5BA=";
   };
 
   nativeBuildInputs = [ pkg-config pruneLibtoolFiles flex bison ];
@@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
     ln -sv xtables-nft-multi $out/bin/ip6tables-save
   '';
 
+  passthru.tests = nixosTests.iptables;
+
   meta = {
     description = "A program to configure the Linux IP packet filtering ruleset";
     homepage = "https://www.netfilter.org/projects/iptables/index.html";
@@ -50,5 +52,15 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     downloadPage = "https://www.netfilter.org/projects/iptables/files/";
     updateWalker = true;
+    longDescription = ''
+      iptables is the userspace command line program used to configure the Linux 2.4.x and later packet filtering ruleset.
+      It is targeted towards system administrators.
+
+      Since Network Address Translation is also configured from the packet filter ruleset,
+      iptables is used for this, too.
+
+      The iptables package also includes ip6tables.
+      ip6tables is used for configuring the IPv6 packet filter.
+    '';
   };
 }
