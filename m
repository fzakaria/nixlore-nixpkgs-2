From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird-lg: 1.2.0 -> 1.3.0
Date: Tue, 13 Jun 2023 18:27:50 +0000
Message-ID: <237606.patch.9b586db319a3@nixpkgs.nixlore.dev>
In-Reply-To: <237606@nixpkgs.nixlore.dev>
References: <237606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237606/commits/9b586db319a37b0a0470f354f1fd812496ed04e9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Fix BGPMAP showing wrong preferred protocol name (#75)
> - Treat empty environment variables as valid settings (#77)
> - Support setting port for WHOIS server on frontend
> - Fix lgproxy handling of very long lines from BIRD daemon
> - Make lgproxy parse allow IP list at startup

https://github.com/xddxdd/bird-lg-go/releases/tag/v1.3.0
(cherry picked from commit f27732cb2960a31b693cb5e56ffb1c022d4874b6)
---
 pkgs/servers/bird-lg/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/bird-lg/default.nix b/pkgs/servers/bird-lg/default.nix
index 3bd0df7072b3..a7df747f6f66 100644
--- a/pkgs/servers/bird-lg/default.nix
+++ b/pkgs/servers/bird-lg/default.nix
@@ -3,13 +3,13 @@ let
   generic = { modRoot, vendorSha256 }:
     buildGoModule rec {
       pname = "bird-lg-${modRoot}";
-      version = "1.2.0";
+      version = "1.3.0";
 
       src = fetchFromGitHub {
         owner = "xddxdd";
         repo = "bird-lg-go";
         rev = "v${version}";
-        sha256 = "sha256-Ldp/c1UU5EFnKjlUqQ+Hh6rVEOYEX7kaDL36edr9pNA=";
+        hash = "sha256-VQJHrC9ag697QfCEre1KvwbotfMm8f1otJ6SPg5zRYM=";
       };
 
       doDist = false;
@@ -32,12 +32,12 @@ let
 
   bird-lg-frontend = generic {
     modRoot = "frontend";
-    vendorSha256 = "sha256-lYOi3tfXYhsFaWgikDUoJYRm8sxFNFKiFQMlVx/8AkA=";
+    vendorSha256 = "sha256-4ajQp425SFciTi2DV3ITW4iQkq6kUJFK2BabTTb87Zo=";
   };
 
   bird-lg-proxy = generic {
     modRoot = "proxy";
-    vendorSha256 = "sha256-QHLq4RuQaCMjefs7Vl7zSVgjLMDXvIZcM8d6/B5ECZc=";
+    vendorSha256 = "sha256-o8F3uNGpz1fZr15HCY2PC7xRx9NakmvYrVQKe42ElOA=";
   };
 in
 symlinkJoin {
