From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vaultwarden.webvault: Use default nodejs version
Date: Sat, 06 May 2023 14:04:29 +0000
Message-ID: <230341.patch.5dbd09e0fabe@nixpkgs.nixlore.dev>
In-Reply-To: <230341@nixpkgs.nixlore.dev>
References: <230341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230341/commits/5dbd09e0fabea16d3a1bd7db547bb757fe34ebe8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NodeJS 16 is going EOL soon, so let's get back onto the default version,
which is at 18 right now.
---
 pkgs/tools/security/vaultwarden/webvault.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
index 7cc2a7e429de..50b5eb633fed 100644
--- a/pkgs/tools/security/vaultwarden/webvault.nix
+++ b/pkgs/tools/security/vaultwarden/webvault.nix
@@ -3,13 +3,10 @@
 , fetchFromGitHub
 , git
 , nixosTests
-, nodejs_16
 , python3
 }:
 
 let
-  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_16; };
-
   version = "2023.3.0b";
 
   bw_web_builds = fetchFromGitHub {
@@ -18,7 +15,7 @@ let
     rev = "v${version}";
     hash = "sha256-3kCgT+NsYU7sRJvw56vcPXS7j+eHxgek195zZnamjJw=";
   };
-in buildNpmPackage' rec {
+in buildNpmPackage rec {
   pname = "vaultwarden-webvault";
   inherit version;
 
