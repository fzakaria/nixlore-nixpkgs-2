From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] php.extensions.apcu: update `src` attribute
Date: Sat, 24 Dec 2022 18:36:43 +0000
Message-ID: <207605.patch.51e1f61039fb@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605/commits/51e1f61039fb163a4bb2aff601010f6f1246b1a3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it can be automatically updated with `nix-update`
---
 pkgs/development/php-packages/apcu/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
index 2755c09d944c..556d28ba0139 100644
--- a/pkgs/development/php-packages/apcu/default.nix
+++ b/pkgs/development/php-packages/apcu/default.nix
@@ -1,10 +1,17 @@
-{ buildPecl, lib, pcre2 }:
+{ buildPecl, lib, pcre2, fetchFromGitHub }:
 
-buildPecl {
+let
+  version = "5.1.22";
+in buildPecl {
+  inherit version;
   pname = "apcu";
 
-  version = "5.1.22";
-  sha256 = "sha256-AQoNj9ES4e16UqNWGR2jaWprdjGUI/ew396u6vy0Gh4=";
+  src = fetchFromGitHub {
+    owner = "krakjoe";
+    repo = "apcu";
+    rev = "v${version}";
+    sha256 = "sha256-L4a+/kWT95a1Km+FzFNiAaBw8enU6k4ZiCFRErjj9o8=";
+  };
 
   buildInputs = [ pcre2 ];
   doCheck = true;
@@ -14,6 +21,7 @@ buildPecl {
   outputs = [ "out" "dev" ];
 
   meta = with lib; {
+    changelog = "https://github.com/krakjoe/apcu/releases/tag/v${version}";
     description = "Userland cache for PHP";
     license = licenses.php301;
     homepage = "https://pecl.php.net/package/APCu";
