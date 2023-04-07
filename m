From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 08:23:38 +0000
Message-ID: <225129.patch.4827b0142bb6@nixpkgs.nixlore.dev>
In-Reply-To: <225129@nixpkgs.nixlore.dev>
References: <225129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225129/commits/4827b0142bb6cbafc1ae7730c72c0d5e4f6afc98
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initialized as a fixed output derivation because composer needs to
access the internet to download dependencies. I've tested the
reproducibility of it following my steps here:

https://discourse.nixos.org/t/reproducibility-checking-with-new-cli-and-fixed-output-derivations/27053

composer2nix didn't work for this package and it seemed simpler to do this.
---
 pkgs/development/tools/phpactor/default.nix | 47 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/tools/phpactor/default.nix

diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
new file mode 100644
index 000000000000..3d51c592bf22
--- /dev/null
+++ b/pkgs/development/tools/phpactor/default.nix
@@ -0,0 +1,47 @@
+{ lib, stdenvNoCC, fetchFromGitHub, php, composer }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "phpactor";
+  version = "2023.01.21";
+
+  src = fetchFromGitHub {
+    owner = "phpactor";
+    repo = "phpactor";
+    rev = version;
+    hash = "sha256-jWZgBEaffjQ5wCStSEe+eIi7BJt6XAQFEjmq5wvW5V8=";
+  };
+
+  buildInputs = [
+    composer
+    php
+  ];
+
+  buildPhase = ''
+    patchShebangs .
+    substituteInPlace composer.json \
+      --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",' \
+      --replace '"name": "phpactor/phpactor",' '"name": "phpactor/phpactor", "version": "${version}",'
+
+    composer dump-autoload --optimize --no-dev
+    composer install --no-interaction --optimize-autoloader --no-dev
+
+    mkdir -p $out/share/php/phpactor $out/bin
+    cp -r . $out/share/php/phpactor
+    ln -s $out/share/php/phpactor/bin/phpactor $out/bin/phpactor
+  '';
+
+  dontInstall = true;
+
+  outputHashMode = "recursive";
+  outputHashAlgo = "sha256";
+  outputHash = "sha256-Vf7tuzKekbWju0Tgef3MTAMi59dDxILV4A3DSRUORts=";
+
+  meta = with lib; {
+    description = "Mainly a PHP Language Server";
+    homepage = "https://github.com/phpactor/phpactor";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ryantm ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73a8cbffd9eb..0f4dcc513fb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16755,6 +16755,7 @@ with pkgs;
   php80Extensions = recurseIntoAttrs php80.extensions;
   php80Packages = recurseIntoAttrs php80.packages;
 
+  phpactor = callPackage ../development/tools/phpactor { composer = phpPackages.composer; };
 
   picoc = callPackage ../development/interpreters/picoc { };
 
