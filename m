From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.composer: unpack phar archive to disable actions specific to it
Date: Mon, 12 Jun 2023 19:01:47 +0000
Message-ID: <237410.patch.dc9dd717425c@nixpkgs.nixlore.dev>
In-Reply-To: <237410@nixpkgs.nixlore.dev>
References: <237410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237410/commits/dc9dd717425c57019d5f4d2cf276a3a28872b6b7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This disable the `self-update` action which cannot work in the Nix
context and gives us the ability to apply patches to Composer sources if
needed.
---
 .../php-packages/composer/default.nix          | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 1c0e30500e21..6128f4ef0cd3 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -9,16 +9,22 @@ mkDerivation rec {
     sha256 = "sha256-klbEwcgDudDLemahq2xzfkjEPMbfe47J7CSXpyS/RN4=";
   };
 
-  dontUnpack = true;
+  unpackPhase = ''
+    runHook preUnpack
+    php -r '(new Phar("${src}"))->extractTo("./");'
+    runHook postUnpack
+  '';
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper php ];
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    install -D $src $out/libexec/composer/composer.phar
-    makeWrapper ${php}/bin/php $out/bin/composer \
-      --add-flags "$out/libexec/composer/composer.phar" \
+    mkdir $out
+    mv * $out/
+    echo '#! ${php}/bin/php' | cat - $out/bin/composer > $out/bin/composer_tmp
+    mv $out/bin/composer_tmp $out/bin/composer
+    chmod +x $out/bin/composer
+    wrapProgram $out/bin/composer \
       --prefix PATH : ${lib.makeBinPath [ unzip ]}
     runHook postInstall
   '';
