From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/35] phpPackages.composer: use `buildComposerProject` builder
Date: Wed, 17 May 2023 15:29:43 +0000
Message-ID: <232450.patch.6e0a609dd741@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/6e0a609dd741d7a0f61787c23d0a817e8cb4c328
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/composer/default.nix         | 58 +++++++++++++------
 1 file changed, 40 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index e3a1037e4dd9..3a29e28ec7c4 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -1,27 +1,49 @@
-{ mkDerivation, fetchurl, makeBinaryWrapper, unzip, lib, php }:
+{ mkDerivation, lib, fetchFromGitHub, php, makeBinaryWrapper, fetchurl, unzip }:
 
-mkDerivation rec {
+php.buildComposerProject (finalAttrs: {
   pname = "composer";
   version = "2.5.5";
 
-  src = fetchurl {
-    url = "https://github.com/composer/composer/releases/download/${version}/composer.phar";
-    sha256 = "sha256-VmptHPS+HMOsiC0qKhOBf/rlTmD1qnyRN0NIEKWAn/w=";
-  };
+  composer = mkDerivation (finalComposerAttrs: {
+    inherit (finalAttrs) version;
+    pname = "composer-phar";
+
+    src = fetchurl {
+      url = "https://github.com/composer/composer/releases/download/${finalAttrs.version}/composer.phar";
+      sha256 = "sha256-VmptHPS+HMOsiC0qKhOBf/rlTmD1qnyRN0NIEKWAn/w=";
+    };
+
+    dontUnpack = true;
 
-  dontUnpack = true;
+    nativeBuildInputs = [ makeBinaryWrapper ];
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/bin
+      install -D $src $out/libexec/composer/composer.phar
+      makeWrapper ${php}/bin/php $out/bin/composer \
+        --add-flags "$out/libexec/composer/composer.phar" \
+        --prefix PATH : ${lib.makeBinPath [ unzip ]}
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      description = "Dependency Manager for PHP, shipped from the PHAR file";
+      license = licenses.mit;
+      homepage = "https://getcomposer.org/";
+      changelog = "https://github.com/composer/composer/releases/tag/${version}";
+      maintainers = with maintainers; [ offline ] ++ teams.php.members;
+    };
+  });
+
+  src = fetchFromGitHub {
+    owner = "composer";
+    repo = "composer";
+    rev = finalAttrs.version;
+    hash = "sha256-eOZVJFa0GViO/jcFIonhJxAHD2DdpLOOmOPtqGMMl2w=";
+  };
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    install -D $src $out/libexec/composer/composer.phar
-    makeWrapper ${php}/bin/php $out/bin/composer \
-      --add-flags "$out/libexec/composer/composer.phar" \
-      --prefix PATH : ${lib.makeBinPath [ unzip ]}
-    runHook postInstall
-  '';
+  vendorHash = "sha256-gv6HMd6qDf1l2jtXdI9sqfWhcxlDknU2sudhGjq9Zyw=";
 
   meta = with lib; {
     description = "Dependency Manager for PHP";
@@ -30,4 +52,4 @@ mkDerivation rec {
     changelog = "https://github.com/composer/composer/releases/tag/${version}";
     maintainers = with maintainers; [ offline ] ++ teams.php.members;
   };
-}
+})
