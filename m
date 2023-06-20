From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibcLocales: enable parallel building
Date: Tue, 20 Jun 2023 08:36:02 +0000
Message-ID: <238728.patch.4d4f5e2db1f4@nixpkgs.nixlore.dev>
In-Reply-To: <238728@nixpkgs.nixlore.dev>
References: <238728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238728/commits/4d4f5e2db1f46114563eeaaf58d51316f31e671c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/locales.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
index 22572a003859..86d6d1438b2d 100644
--- a/pkgs/development/libraries/glibc/locales.nix
+++ b/pkgs/development/libraries/glibc/locales.nix
@@ -60,11 +60,11 @@
       echo SUPPORTED-LOCALES='${toString locales}' > ../glibc-2*/localedata/SUPPORTED
     '';
 
+  enableParallelBuilding = true;
+
   makeFlags = (previousAttrs.makeFlags or []) ++ [
     "localedata/install-locales"
     "localedir=${builtins.placeholder "out"}/lib/locale"
-  ] ++ lib.optionals finalAttrs.finalPackage.enableParallelInstalling [
-    "PARALLELMFLAGS=-j$(NIX_BUILD_CORES)"
   ];
 
   installPhase =
