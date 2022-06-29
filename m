From: "Alexander Krimm" <A.Krimm@gsi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scenic-view: use jdk11
Date: Wed, 29 Jun 2022 16:54:46 +0000
Message-ID: <179587.patch.061ffd99beb5@nixpkgs.nixlore.dev>
In-Reply-To: <179587@nixpkgs.nixlore.dev>
References: <179587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179587/commits/061ffd99beb56d29921a0b9c86c067db256222bb
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The now default jdk17 is missing javafx webkit module path and fails
with: `java.lang.UnsatisfiedLinkError: no jfxwebkit in java.library.path: /nix/store/mnld7zw0l4zv842g4gmics8729jl852l-openjfx-modular-sdk-15.0.1+1/modules_libs/javafx.graphics/:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib`
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92c47cbd5be2..287025995f66 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16446,7 +16446,7 @@ with pkgs;
 
   scenebuilder = callPackage ../development/tools/scenebuilder { };
 
-  scenic-view = callPackage ../development/tools/scenic-view { };
+  scenic-view = callPackage ../development/tools/scenic-view { jdk = jdk11; };
 
   shncpd = callPackage ../tools/networking/shncpd { };
 
