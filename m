From: "Nick Fraser" <icanlosh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu: Fixed source download URL.
Date: Sun, 27 Dec 2020 00:28:50 +0000
Message-ID: <107680.patch.1da03f0c4bed@nixpkgs.nixlore.dev>
In-Reply-To: <107680@nixpkgs.nixlore.dev>
References: <107680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107680/commits/1da03f0c4bed1c446e1db67350c76c5332258f8f
X-GitHub-Login: nickfraser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/icu/base.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/icu/base.nix b/pkgs/development/libraries/icu/base.nix
index e51224433e8b..ea2f3ce94292 100644
--- a/pkgs/development/libraries/icu/base.nix
+++ b/pkgs/development/libraries/icu/base.nix
@@ -9,8 +9,7 @@ let
 
   baseAttrs = {
     src = fetchurl {
-      url = "http://download.icu-project.org/files/${pname}/${version}/${pname}-"
-        + (stdenv.lib.replaceChars ["."] ["_"] version) + "-src.tgz";
+      url = "https://github.com/unicode-org/icu/releases/download/release-${lib.replaceChars [ "." ] [ "-" ] version}/icu4c-${lib.replaceChars [ "." ] [ "_" ] version}-src.tgz";
       inherit sha256;
     };
 
