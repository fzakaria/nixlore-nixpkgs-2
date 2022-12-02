From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] ballerina: use openjdk_headless
Date: Fri, 02 Dec 2022 15:18:34 +0000
Message-ID: <204126.patch.05ac9251691c@nixpkgs.nixlore.dev>
In-Reply-To: <204126@nixpkgs.nixlore.dev>
References: <204126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204126/commits/05ac9251691c2394c1df54c295b60d915d51c55e
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-headless version depends on Python 2.

(cherry picked from commit ce0bc3ab8552a0df88a42c58d659705d6c5c3c0d)
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee05a707a32e..fbfa38f9c9a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13474,7 +13474,9 @@ with pkgs;
 
   avra = callPackage ../development/compilers/avra { };
 
-  ballerina = callPackage ../development/compilers/ballerina { openjdk = openjdk11; };
+  ballerina = callPackage ../development/compilers/ballerina {
+    openjdk = openjdk11_headless;
+  };
 
   beekeeper-studio = callPackage ../development/tools/database/beekeeper-studio { };
 
