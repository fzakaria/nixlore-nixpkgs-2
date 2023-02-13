From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] graalvmCEProducts.buildGraalvmProduct: make it overridable
Date: Mon, 13 Feb 2023 21:37:33 +0000
Message-ID: <216228.patch.171730f0f744@nixpkgs.nixlore.dev>
In-Reply-To: <216228@nixpkgs.nixlore.dev>
References: <216228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216228/commits/171730f0f744675b14fdc3109f0bb2dd92b59dde
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/community-edition/buildGraalvm.nix        | 1 -
 .../development/compilers/graalvm/community-edition/default.nix | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index 0abc92f6ed25..3a72aa72cd72 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -139,7 +139,6 @@ let
     };
 
     meta = with lib; ({
-      inherit platforms;
       homepage = "https://www.graalvm.org/";
       description = "High-Performance Polyglot VM";
       license = with licenses; [ upl gpl2Classpath bsd3 ];
diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index 4008b0b925ba..49d54ab33f87 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -7,7 +7,7 @@
 
 let
   buildGraalvm = lib.makeOverridable (callPackage ./buildGraalvm.nix { inherit Foundation; });
-  buildGraalvmProduct = callPackage ./buildGraalvmProduct.nix { };
+  buildGraalvmProduct = lib.makeOverridable (callPackage ./buildGraalvmProduct.nix { });
   javaPlatform = {
     "aarch64-linux" = "linux-aarch64";
     "x86_64-linux" = "linux-amd64";
