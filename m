From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: remove darwin wrapper
Date: Sat, 09 Oct 2021 02:39:06 +0000
Message-ID: <141061.patch.d53226077545@nixpkgs.nixlore.dev>
In-Reply-To: <141061@nixpkgs.nixlore.dev>
References: <141061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141061/commits/d532260775458198b8eafbfacf324d698b2773d3
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- wrapping gvproxy doesn't work since 3.4
- store paths are written to config files which then break when GCed
---
 pkgs/applications/virtualization/podman/wrapper.nix | 10 +---------
 pkgs/top-level/all-packages.nix                     |  5 ++++-
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/virtualization/podman/wrapper.nix b/pkgs/applications/virtualization/podman/wrapper.nix
index 400232d2246d..c9ec18593dff 100644
--- a/pkgs/applications/virtualization/podman/wrapper.nix
+++ b/pkgs/applications/virtualization/podman/wrapper.nix
@@ -2,7 +2,6 @@
 , runCommand
 , makeWrapper
 , lib
-, stdenv
 , extraPackages ? []
 , podman # Docker compat
 , runc # Default container runtime
@@ -14,15 +13,12 @@
 , cni-plugins # not added to path
 , iptables
 , iproute2
-, gvproxy
-, qemu
-, xz
 }:
 
 let
   podman = podman-unwrapped;
 
-  binPath = lib.makeBinPath ([ ] ++ lib.optionals stdenv.isLinux [
+  binPath = lib.makeBinPath ([
     runc
     crun
     conmon
@@ -31,10 +27,6 @@ let
     util-linux
     iptables
     iproute2
-  ] ++ lib.optionals stdenv.isDarwin [
-    gvproxy
-    qemu
-    xz
   ] ++ extraPackages);
 
 in runCommand podman.name {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20960558ccec..1f680e407bda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8413,7 +8413,10 @@ with pkgs;
 
   podiff = callPackage ../tools/text/podiff { };
 
-  podman = callPackage ../applications/virtualization/podman/wrapper.nix { };
+  podman = if stdenv.isDarwin then
+    callPackage ../applications/virtualization/podman { }
+  else
+    callPackage ../applications/virtualization/podman/wrapper.nix { };
   podman-unwrapped = callPackage ../applications/virtualization/podman { };
 
   podman-compose = python3Packages.callPackage ../applications/virtualization/podman-compose {};
