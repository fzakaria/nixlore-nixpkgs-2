From: "penglei" <penglei@ybyte.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level: update comment to make braces are paired
Date: Tue, 01 Nov 2022 12:24:52 +0000
Message-ID: <198935.patch.b0f8e2753e4a@nixpkgs.nixlore.dev>
In-Reply-To: <198935@nixpkgs.nixlore.dev>
References: <198935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198935/commits/b0f8e2753e4a6d34ea531bae946acc215838495c
X-GitHub-Login: penglei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bf8a4095649..319ef4cf146e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16480,7 +16480,7 @@ with pkgs;
   # packageOverrides to set extraConfig.
   #
   # Example using Nix daemon (i.e. multiuser Nix install or on NixOS):
-  #    packageOverrides = pkgs: {
+  #   packageOverrides = pkgs: {
   #     ccacheWrapper = pkgs.ccacheWrapper.override {
   #       extraConfig = ''
   #         export CCACHE_COMPRESS=1
@@ -16488,6 +16488,7 @@ with pkgs;
   #         export CCACHE_UMASK=007
   #       '';
   #     };
+  #   }
   # You can use a different directory, but whichever directory you choose
   # should be owned by user root, group nixbld with permissions 0770.
   ccacheWrapper = makeOverridable ({ extraConfig, cc }:
@@ -16723,16 +16724,17 @@ with pkgs;
 
   # distccWrapper: wrapper that works as gcc or g++
   # It can be used by setting in nixpkgs config like this, for example:
-  #    replaceStdenv = { pkgs }: pkgs.distccStdenv;
+  #   replaceStdenv = { pkgs }: pkgs.distccStdenv;
   # But if you build in chroot, a default 'nix' will create
   # a new net namespace, and won't have network access.
   # You can use an override in packageOverrides to set extraConfig:
-  #    packageOverrides = pkgs: {
+  #   packageOverrides = pkgs: {
   #     distccWrapper = pkgs.distccWrapper.override {
   #       extraConfig = ''
   #         DISTCC_HOSTS="myhost1 myhost2"
   #       '';
   #     };
+  #   }
   #
   distccWrapper = makeOverridable ({ extraConfig ? "" }:
     wrapCC (distcc.links extraConfig)) {};
