From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] php.extensions.pcov: update `src` attribute
Date: Sat, 24 Dec 2022 18:36:49 +0000
Message-ID: <207605.patch.5e4eb3caa164@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605/commits/5e4eb3caa1648950db06ea83d710a7d3e3b5cd9d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it can be automatically updated with `nix-update`
---
 pkgs/development/php-packages/pcov/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/pcov/default.nix b/pkgs/development/php-packages/pcov/default.nix
index 88c18ed64a24..a25479893dbf 100644
--- a/pkgs/development/php-packages/pcov/default.nix
+++ b/pkgs/development/php-packages/pcov/default.nix
@@ -1,14 +1,22 @@
-{ buildPecl, lib, pcre2 }:
+{ buildPecl, lib, php, pcre2, fetchFromGitHub }:
 
-buildPecl {
+let
+  version = "1.0.11";
+in buildPecl {
+  inherit version;
   pname = "pcov";
 
-  version = "1.0.11";
-  sha256 = "sha256-rSLmTNOvBlMwGCrBQsHDq0Dek0SCzUAPi9dgZBMKwkI=";
+  src = fetchFromGitHub {
+    owner = "krakjoe";
+    repo = "pcov";
+    rev = "v${version}";
+    sha256 = "sha256-lyY17Y9chpTO8oeWmDGSh0YSnipYqCuy1qmn9su5Eu8=";
+  };
 
   buildInputs = [ pcre2 ];
 
   meta = with lib; {
+    changelog = "https://github.com/krakjoe/pcov/releases/tag/v${version}";
     description = "A self contained php-code-coverage compatible driver for PHP.";
     license = licenses.php301;
     homepage = "https://github.com/krakjoe/pcov";
