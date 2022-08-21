From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zine: add missing Darwin frameworks
Date: Sun, 21 Aug 2022 00:03:01 +0000
Message-ID: <187659.patch.86c9a2c5100c@nixpkgs.nixlore.dev>
In-Reply-To: <187659@nixpkgs.nixlore.dev>
References: <187659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187659/commits/86c9a2c5100c9f0f2254fc056ed71b2d375a2b0a
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zine/default.nix | 7 ++++---
 pkgs/top-level/all-packages.nix         | 4 +++-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/zine/default.nix b/pkgs/applications/misc/zine/default.nix
index 28fdaebe35ea..fe04d8071a59 100644
--- a/pkgs/applications/misc/zine/default.nix
+++ b/pkgs/applications/misc/zine/default.nix
@@ -4,6 +4,8 @@
 , rustPlatform
 , pkg-config
 , openssl
+, CoreServices
+, Security
 }:
 rustPlatform.buildRustPackage rec {
   pname = "zine";
@@ -23,9 +25,8 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     pkg-config
   ];
-  buildInputs = [
-    openssl
-  ];
+
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];
 
   meta = with lib; {
     description = "A simple and opinionated tool to build your own magazine";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cf743a4a780..9d0ae254eab5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32014,7 +32014,9 @@ with pkgs;
 
   zim = callPackage ../applications/office/zim { };
 
-  zine = callPackage ../applications/misc/zine { };
+  zine = callPackage ../applications/misc/zine {
+    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
+  };
 
   zita-ajbridge = callPackage ../applications/audio/zita-ajbridge { };
 
