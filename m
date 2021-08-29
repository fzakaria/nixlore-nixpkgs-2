From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/37] gnutls: fix static build
Date: Sun, 29 Aug 2021 17:59:32 +0000
Message-ID: <136107.patch.b1d2c484a917@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/b1d2c484a917b851027193cd74a24eb2584331c5
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gnutls/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 4c4094987dde..cc3e2f98ec47 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -26,7 +26,8 @@ stdenv.mkDerivation rec {
     sha256 = "646e6c5a9a185faa4cea796d378a1ba8e1148dbb197ca6605f95986a25af2752";
   };
 
-  outputs = [ "bin" "dev" "out" "man" "devdoc" ];
+  outputs = [ "bin" "dev" "out" ] ++
+   lib.optionals (!stdenv.hostPlatform.isStatic) ["man" "devdoc" ];
   # Not normally useful docs.
   outputInfo = "devdoc";
   outputDoc  = "devdoc";
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
     "--with-guile-site-dir=\${out}/share/guile/site"
     "--with-guile-site-ccache-dir=\${out}/share/guile/site"
     "--with-guile-extension-dir=\${out}/share/guile/site"
-  ];
+  ] ++ lib.optionals stdenv.hostPlatform.isStatic [ "--disable-tests" "--disable-doc" ];
 
   enableParallelBuilding = true;
 
