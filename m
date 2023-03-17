From: "Daniel Weipert" <code@drogueronin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.phpunit: init at 10.0.16
Date: Fri, 17 Mar 2023 15:13:10 +0000
Message-ID: <221671.patch.3034238853f7@nixpkgs.nixlore.dev>
In-Reply-To: <221671@nixpkgs.nixlore.dev>
References: <221671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221671/commits/3034238853f79ee680a22eb6da6f435d8c54cadb
X-GitHub-Login: dweipert-3138720606
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/phpunit/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/php-packages/phpunit/default.nix

diff --git a/pkgs/development/php-packages/phpunit/default.nix b/pkgs/development/php-packages/phpunit/default.nix
new file mode 100644
index 000000000000..aeb38f120a21
--- /dev/null
+++ b/pkgs/development/php-packages/phpunit/default.nix
@@ -0,0 +1,33 @@
+{ mkDerivation, fetchurl, makeWrapper, lib, php }:
+let
+  pname = "phpunit";
+  version = "10.0.16";
+in
+mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://phar.phpunit.de/phpunit-${version}.phar";
+    sha256 = "e/wUIri2y4yKI1V+U/vAD3ef2ZeKxBcFrb0Ay/rlTtM=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -D $src $out/libexec/phpunit/phpunit.phar
+    makeWrapper ${php}/bin/php $out/bin/phpunit \
+      --add-flags "$out/libexec/phpunit/phpunit.phar"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "PHP testing framework";
+    license = licenses.bsd3;
+    homepage = "https://phpunit.de";
+    maintainers = with maintainers; teams.php.members;
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index af4f288bb7e7..ce1cab4e0cd0 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -199,6 +199,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     phpstan = callPackage ../development/php-packages/phpstan { };
 
+    phpunit = callPackage ../development/php-packages/phpunit { };
+
     psalm = callPackage ../development/php-packages/psalm { };
 
     psysh = callPackage ../development/php-packages/psysh { };
