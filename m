From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] openjdk*: Make bootstrap headless
Date: Thu, 29 Sep 2022 09:59:54 +0000
Message-ID: <193494.patch.19313d0fa25e@nixpkgs.nixlore.dev>
In-Reply-To: <193494@nixpkgs.nixlore.dev>
References: <193494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193494/commits/19313d0fa25e0180133ae9dfb936db80f68d0a13
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the build closure size.
Reducing the build closure size reduces the number of rebuilds
across time and it helps with such tasks as bisecting the staging
branch.
---
 pkgs/top-level/java-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index c246040a9747..cb4f15ab861c 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -45,7 +45,7 @@ in {
     mkBootstrap = adoptopenjdk: path: args:
       /* adoptopenjdk not available for i686, so fall back to our old builds for bootstrapping */
       if   adoptopenjdk.jdk-hotspot.meta.available
-      then adoptopenjdk.jdk-hotspot
+      then adoptopenjdk.jdk-hotspot.override { gtkSupport = false; }
       else callPackage path args;
 
     mkOpenjdk = path-linux: path-darwin: args:
