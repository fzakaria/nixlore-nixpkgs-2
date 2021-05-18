From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpackerr: fix darwin build
Date: Tue, 18 May 2021 07:08:02 +0000
Message-ID: <123458.patch.60fcee7e5bd3@nixpkgs.nixlore.dev>
In-Reply-To: <123458@nixpkgs.nixlore.dev>
References: <123458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123458/commits/60fcee7e5bd31ee2a5286c7bde20c57fc5c021a4
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unpackerr/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix    | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unpackerr/default.nix b/pkgs/servers/unpackerr/default.nix
index 2429e36f2cac..2e024010d416 100644
--- a/pkgs/servers/unpackerr/default.nix
+++ b/pkgs/servers/unpackerr/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildGoModule }:
+{ lib, stdenv, fetchFromGitHub, buildGoModule, Cocoa, WebKit }:
 
 buildGoModule rec {
   pname = "unpackerr";
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "1j79vmf0mkwkqrg5j6fm2b8y3a23y039kbiqkiwb56724bmd27dd";
 
+  buildInputs = lib.optionals stdenv.isDarwin [ Cocoa WebKit ];
+
   meta = with lib; {
     description = "Extracts downloads for Radarr, Sonarr, Lidarr - Deletes extracted files after import";
     homepage = "https://github.com/davidnewhall/unpackerr";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea30e6f58b4d..f8cfc056dc22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19653,7 +19653,9 @@ in
     unifi6;
   unifi = unifi6;
 
-  unpackerr = callPackage ../servers/unpackerr { };
+  unpackerr = callPackage ../servers/unpackerr {
+    inherit (darwin.apple_sdk.frameworks) Cocoa WebKit;
+  };
 
   urserver = callPackage ../servers/urserver { };
 
