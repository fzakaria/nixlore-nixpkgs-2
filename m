From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/science/math/latte-integrale/default.nix
Date: Sat, 10 Sep 2022 14:31:19 +0000
Message-ID: <190683.patch.0d6a57de834f@nixpkgs.nixlore.dev>
In-Reply-To: <190683@nixpkgs.nixlore.dev>
References: <190683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190683/commits/0d6a57de834fc697ae82679ee1140cefd9650e4e
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/latte-integrale/default.nix        | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/science/math/latte-integrale/default.nix b/pkgs/development/libraries/science/math/latte-integrale/default.nix
index a712de8286b1..7eb485974ff2 100644
--- a/pkgs/development/libraries/science/math/latte-integrale/default.nix
+++ b/pkgs/development/libraries/science/math/latte-integrale/default.nix
@@ -11,15 +11,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "latte-integrale";
   version = "1.7.6";
 
-  src =
-    let
-      inherit (finalAttrs) version;
-      tag = "version_${lib.replaceStrings ["."] ["_"] version}";
-    in
-    fetchurl {
-      url = "https://github.com/latte-int/latte/releases/download/${tag}/latte-int-${version}.tar.gz";
-      sha256 = "sha256-AGwQ6+XVv9ybFZy6YmSkQyhh/nY84F/oIWJKt9P8IXA=";
-    };
+  src = fetchurl {
+    url = "https://github.com/latte-int/latte/releases/download/version_${lib.replaceStrings ["."] ["_"] finalAttrs.version}/latte-int-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-AGwQ6+XVv9ybFZy6YmSkQyhh/nY84F/oIWJKt9P8IXA=";
+  };
 
   patches = [
     # C++17 compat
