From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] composer: init at 2.5.8
Date: Sun, 09 Apr 2023 09:56:05 +0000
Message-ID: <225401.patch.738a6837c13b@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401/commits/738a6837c13b6b2962fd5b13acc74131c5ec9a2f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/composer/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/misc/composer/default.nix

diff --git a/pkgs/development/tools/misc/composer/default.nix b/pkgs/development/tools/misc/composer/default.nix
new file mode 100644
index 000000000000..6667a8c0efe9
--- /dev/null
+++ b/pkgs/development/tools/misc/composer/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenvNoCC, fetchurl, php, unzip, _7zz, xz, git, curl, cacert, makeBinaryWrapper }:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "composer-phar";
+  version = "2.5.8";
+
+  src = fetchurl {
+    url = "https://github.com/composer/composer/releases/download/${finalAttrs.version}/composer.phar";
+    hash = "sha256-8Hk0+tRPkEjA3IdaUGzKMcwnlNauv8GGfzsfv0jc4sU=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -D $src $out/libexec/composer/composer.phar
+    makeWrapper ${php}/bin/php $out/bin/composer \
+      --add-flags "$out/libexec/composer/composer.phar" \
+      --prefix PATH : ${lib.makeBinPath [ _7zz cacert curl git unzip xz ]}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Dependency Manager for PHP, shipped from the PHAR file";
+    license = lib.licenses.mit;
+    homepage = "https://getcomposer.org/";
+    changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
+    maintainers = lib.teams.php.members;
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6baf1c930ee2..8b7211db4e38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17723,6 +17723,8 @@ with pkgs;
 
 
   # PHP interpreters, packages and extensions.
+
+  composer = callPackage ../development/tools/misc/composer { };
   #
   # Set default PHP interpreter, extensions and packages
   php = php82;
