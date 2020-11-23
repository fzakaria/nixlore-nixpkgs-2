From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextpnr: fix build on Darwin
Date: Mon, 23 Nov 2020 16:32:24 +0000
Message-ID: <104682.patch.edb10b0eba54@nixpkgs.nixlore.dev>
In-Reply-To: <104682@nixpkgs.nixlore.dev>
References: <104682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104682/commits/edb10b0eba54563a2a7e379c112a9ba1277f2ba5
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QT513 and above is broken on Darwin. `libsForQt5` automatically uses `libsForQt512` on Darwin. nextpnr seems to work fine with the latest QT version on Linux.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4bd03bb18e6..bc4178ea9f8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9766,7 +9766,7 @@ in
 
   neko = callPackage ../development/compilers/neko { };
 
-  nextpnr = libsForQt514.callPackage ../development/compilers/nextpnr {
+  nextpnr = libsForQt5.callPackage ../development/compilers/nextpnr {
     inherit (darwin.apple_sdk.frameworks) OpenGL;
   };
 
