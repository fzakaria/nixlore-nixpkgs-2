From: "Eldritch Cookie" <eldritch.cookie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maptool: fix javascript evaluation
Date: Wed, 02 Aug 2023 18:03:18 +0000
Message-ID: <246830.patch.0b88ffbc34b3@nixpkgs.nixlore.dev>
In-Reply-To: <246830@nixpkgs.nixlore.dev>
References: <246830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246830/commits/0b88ffbc34b39a568c356809cda4b7104d6c1c1a
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with temurin the js.eval, js.evalNS and js.evalURI macro functions and probably
more weren't working using graalvm with at least the js installable
makes the macros work
---
 pkgs/top-level/all-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a9362c02dcf..319611815a88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37530,10 +37530,7 @@ with pkgs;
   };
 
   maptool = callPackage ../games/maptool {
-    # MapTool is fussy about which JRE it uses; OpenJDK will leave it hanging
-    # at launch in a class initialization deadlock. MapTool ships Temurin with
-    # their pre-built releases so we might as well use it too.
-    jre = temurin-bin-17;
+    jre = graalvmCEPackages.graalvm17-ce-full;
     openjfx = openjfx17;
   };
 
