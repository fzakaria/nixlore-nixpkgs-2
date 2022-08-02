From: "Benjamin Grosse" <ste3ls@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/pi/pista/package.nix
Date: Tue, 02 Aug 2022 08:02:13 +0000
Message-ID: <184768.patch.4339e7462c48@nixpkgs.nixlore.dev>
In-Reply-To: <184768@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768/commits/4339e7462c4824e18f4941e1a69a109ab2a92c2e
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/pi/pista/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pista/package.nix b/pkgs/by-name/pi/pista/package.nix
index 4362b68aa400..a6bd77be0843 100644
--- a/pkgs/by-name/pi/pista/package.nix
+++ b/pkgs/by-name/pi/pista/package.nix
@@ -21,8 +21,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-ADollmF60nJN8tnOZRCi755enFhf6A6M/1xqow9z110=";
 
-  buildInputs = lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.Security
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     zlib
   ];
   doCheck = false; # no tests
