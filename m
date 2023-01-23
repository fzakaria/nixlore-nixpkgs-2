From: "Fabrizio Balliano" <fabrizio.balliano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] using variable
Date: Mon, 23 Jan 2023 11:25:26 +0000
Message-ID: <212249.patch.9ce61b531fb9@nixpkgs.nixlore.dev>
In-Reply-To: <212249@nixpkgs.nixlore.dev>
References: <212249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212249/commits/9ce61b531fb948fa2cd8fc2b45b79c703a8a0b74
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/n98-magerun/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/n98-magerun/default.nix b/pkgs/development/php-packages/n98-magerun/default.nix
index 88040eed2343..6768ea6e796d 100644
--- a/pkgs/development/php-packages/n98-magerun/default.nix
+++ b/pkgs/development/php-packages/n98-magerun/default.nix
@@ -8,7 +8,7 @@ mkDerivation {
   inherit pname version;
 
   src = fetchurl {
-    url = "https://files.magerun.net/n98-magerun-2.3.0.phar";
+    url = "https://files.magerun.net/n98-magerun-${version}.phar";
     sha256 = "b3e09dafccd4dd505a073c4e8789d78ea3def893cfc475a214e1154bff3aa8e4";
   };
 
@@ -19,9 +19,9 @@ mkDerivation {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
-    install -D $src $out/libexec/n98-magerun/n98-magerun.phar
+    install -D $src $out/libexec/n98-magerun/n98-magerun-${version}.phar
     makeWrapper ${php}/bin/php $out/bin/n98-magerun \
-      --add-flags "$out/libexec/n98-magerun/n98-magerun.phar" \
+      --add-flags "$out/libexec/n98-magerun/n98-magerun-${version}.phar" \
       --prefix PATH : ${lib.makeBinPath [ unzip ]}
     runHook postInstall
   '';
