From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix-moretea-openssl_1_1: pass openssl for Node.js v18, unbreak this module
Date: Sat, 24 Sep 2022 15:58:22 +0000
Message-ID: <192784.patch.e7585fad462d@nixpkgs.nixlore.dev>
In-Reply-To: <192784@nixpkgs.nixlore.dev>
References: <192784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192784/commits/e7585fad462d768f72f1a6d3fd945473655f0fe1
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v18.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 31b4b8d73e89..d5e8b026ef39 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -1,7 +1,8 @@
-{ callPackage, fetchpatch, python3, enableNpm ? true }:
+{ callPackage, openssl, fetchpatch, python3, enableNpm ? true }:
 
 let
   buildNodejs = callPackage ./nodejs.nix {
+    inherit openssl;
     python = python3;
   };
 in
