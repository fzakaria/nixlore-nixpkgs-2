From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lxd: split into unwrapped and wrapper
Date: Wed, 14 Dec 2022 04:29:57 +0000
Message-ID: <206016.patch.3c8204429367@nixpkgs.nixlore.dev>
In-Reply-To: <206016@nixpkgs.nixlore.dev>
References: <206016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206016/commits/3c8204429367adfe4d30643a9db1b74ac4a2b480
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/lxd/default.nix            | 33 +-------------
 .../virtualization/lxd/wrapper.nix            | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 50 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/applications/virtualization/lxd/wrapper.nix

diff --git a/pkgs/applications/virtualization/lxd/default.nix b/pkgs/applications/virtualization/lxd/default.nix
index 2265e4880415..81569a255327 100644
--- a/pkgs/applications/virtualization/lxd/default.nix
+++ b/pkgs/applications/virtualization/lxd/default.nix
@@ -4,34 +4,17 @@
 , lxc
 , buildGoModule
 , fetchurl
-, makeWrapper
 , acl
-, rsync
-, gnutar
-, xz
-, btrfs-progs
-, gzip
-, dnsmasq
-, attr
-, squashfsTools
-, iproute2
-, iptables
 , libcap
 , dqlite
 , raft-canonical
 , sqlite-replication
 , udev
-, writeShellScriptBin
-, apparmor-profiles
-, apparmor-parser
-, criu
-, bash
 , installShellFiles
-, nixosTests
 }:
 
 buildGoModule rec {
-  pname = "lxd";
+  pname = "lxd-unwrapped";
   version = "5.8";
 
   src = fetchurl {
@@ -51,7 +34,7 @@ buildGoModule rec {
 
   excludedPackages = [ "test" "lxd/db/generate" ];
 
-  nativeBuildInputs = [ installShellFiles pkg-config makeWrapper ];
+  nativeBuildInputs = [ installShellFiles pkg-config ];
   buildInputs = [
     lxc
     acl
@@ -84,21 +67,9 @@ buildGoModule rec {
     '';
 
   postInstall = ''
-    wrapProgram $out/bin/lxd --prefix PATH : ${lib.makeBinPath (
-      [ iptables ]
-      ++ [ acl rsync gnutar xz btrfs-progs gzip dnsmasq squashfsTools iproute2 bash criu attr ]
-      ++ [ (writeShellScriptBin "apparmor_parser" ''
-             exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
-           '') ]
-      )
-    }
-
     installShellCompletion --bash --name lxd ./scripts/bash/lxd-client
   '';
 
-  passthru.tests.lxd = nixosTests.lxd;
-  passthru.tests.lxd-nftables = nixosTests.lxd-nftables;
-
   meta = with lib; {
     description = "Daemon based on liblxc offering a REST API to manage containers";
     homepage = "https://linuxcontainers.org/lxd/";
diff --git a/pkgs/applications/virtualization/lxd/wrapper.nix b/pkgs/applications/virtualization/lxd/wrapper.nix
new file mode 100644
index 000000000000..2ddc1fa7ed8a
--- /dev/null
+++ b/pkgs/applications/virtualization/lxd/wrapper.nix
@@ -0,0 +1,45 @@
+{ lib
+, makeWrapper
+, acl
+, rsync
+, gnutar
+, xz
+, btrfs-progs
+, gzip
+, dnsmasq
+, attr
+, squashfsTools
+, iproute2
+, iptables
+, writeShellScriptBin
+, apparmor-profiles
+, apparmor-parser
+, criu
+, bash
+, nixosTests
+, lxd-unwrapped
+, symlinkJoin
+}:
+symlinkJoin {
+  name = "lxd-${lxd-unwrapped.version}";
+
+  paths = [ lxd-unwrapped ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+      wrapProgram $out/bin/lxd --prefix PATH : ${lib.makeBinPath (
+      [ iptables ]
+      ++ [ acl rsync gnutar xz btrfs-progs gzip dnsmasq squashfsTools iproute2 bash criu attr ]
+      ++ [ (writeShellScriptBin "apparmor_parser" ''
+             exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
+           '') ]
+      )
+    }
+  '';
+
+  passthru.tests.lxd = nixosTests.lxd;
+  passthru.tests.lxd-nftables = nixosTests.lxd-nftables;
+
+  inherit (lxd-unwrapped) meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04a4238e3372..05e4dd415192 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9323,7 +9323,9 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
   lxcfs = callPackage ../os-specific/linux/lxcfs { };
-  lxd = callPackage ../applications/virtualization/lxd { };
+
+  lxd = callPackage ../applications/virtualization/lxd/wrapper.nix { };
+  lxd-unwrapped = callPackage ../applications/virtualization/lxd { };
 
   lxd-image-server = callPackage ../tools/virtualization/lxd-image-server { };
 
