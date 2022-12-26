From: "Mark Pashmfouroush" <mark@markpash.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: fix static builds
Date: Mon, 26 Dec 2022 06:22:40 +0000
Message-ID: <207805.patch.526ccdedefea@nixpkgs.nixlore.dev>
In-Reply-To: <207805@nixpkgs.nixlore.dev>
References: <207805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207805/commits/526ccdedefea129a468c951e4e97d0819781a628
X-GitHub-Login: markpash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mark Pashmfouroush <mark@markpash.me>
---
 pkgs/development/libraries/mbedtls/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
index 3383d3f8cc44..adc46adb75fb 100644
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ b/pkgs/development/libraries/mbedtls/generic.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
-    "-DUSE_SHARED_MBEDTLS_LIBRARY=on"
+    "-DUSE_SHARED_MBEDTLS_LIBRARY=${if stdenv.hostPlatform.isStatic then "off" else "on"}"
 
     # Avoid a dependency on jsonschema and jinja2 by not generating source code
     # using python. In releases, these generated files are already present in
