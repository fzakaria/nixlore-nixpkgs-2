From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pygame: pin to SDL2_2_24 to fix build
Date: Tue, 28 Feb 2023 15:57:38 +0000
Message-ID: <218824.patch.9550048bffe9@nixpkgs.nixlore.dev>
In-Reply-To: <218824@nixpkgs.nixlore.dev>
References: <218824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218824/commits/9550048bffe90762c7a3bc52436961b2ebbfce5b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index debe30412674..2ca8ff8a3b11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8162,6 +8162,7 @@ self: super: with self; {
 
   pygame = callPackage ../development/python-modules/pygame {
     inherit (pkgs.darwin.apple_sdk.frameworks) AppKit;
+    SDL2 = pkgs.SDL2_2_24;
     SDL2_image = pkgs.SDL2_image_2_0_5;
   };
 
