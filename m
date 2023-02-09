From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Adding quarto-cli as input to quarto-r package. Used substituteInPlace to patch find_quarto() and quarto_path() functions. Tested those functions and quarto_render().
Date: Thu, 09 Feb 2023 03:15:12 +0000
Message-ID: <215430.patch.ad58b62e9f5c@nixpkgs.nixlore.dev>
In-Reply-To: <215430@nixpkgs.nixlore.dev>
References: <215430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215430/commits/ad58b62e9f5cedd91b992a9e2a1c4ac5ba3b5878
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1d61428960ab..9098d9c93d66 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1016,6 +1016,13 @@ let
       '';
     });
 
+    quarto = old.quarto.overrideDerivation (attrs: {
+      postPatch = ''
+        substituteInPlace "R/quarto.R" \
+          --replace "path_env <- Sys.getenv(\"QUARTO_PATH\", unset = NA)" "path_env <- Sys.getenv(\"QUARTO_PATH\", unset = '${pkgs.quarto}/bin/quarto')"
+      '';
+    });
+
     s2 = old.s2.overrideDerivation (attrs: {
       PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include";
       PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -lssl -lcrypto";
