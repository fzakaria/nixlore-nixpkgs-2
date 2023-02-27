From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdoc: 0.13.0 -> 0.14.0; fix darwin build
Date: Mon, 27 Feb 2023 05:40:26 +0000
Message-ID: <218562.patch.496cb1e30fb9@nixpkgs.nixlore.dev>
In-Reply-To: <218562@nixpkgs.nixlore.dev>
References: <218562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218562/commits/496cb1e30fb98d430754650c88ef7a46e8dcc4b8
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mmdoc/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/mmdoc/default.nix b/pkgs/tools/text/mmdoc/default.nix
index 1a1c531f6296..470e14988947 100644
--- a/pkgs/tools/text/mmdoc/default.nix
+++ b/pkgs/tools/text/mmdoc/default.nix
@@ -12,23 +12,20 @@
 
 stdenv.mkDerivation rec {
   pname = "mmdoc";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "ryantm";
     repo = "mmdoc";
     rev = version;
-    hash = "sha256-ZPdAMlKGwEO54hxHcQh1xgu6eUGsoX12xD/9JehzRdw=";
+    hash = "sha256-1e6TS4TjshicUdT7wuvLsDpotr2LUxbn15r+eNXMo2M=";
   };
 
   nativeBuildInputs = [ ninja meson pkg-config xxd ];
 
   buildInputs = [ cmark-gfm fastJson libzip ];
 
-  doCheck = stdenv.isx86_64;
-
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Minimal Markdown Documentation";
     homepage = "https://github.com/ryantm/mmdoc";
     license = licenses.cc0;
