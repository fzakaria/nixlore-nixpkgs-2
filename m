From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php.packages.phpbench: init at 1.1.3
Date: Fri, 05 Nov 2021 08:07:16 +0000
Message-ID: <144711.patch.1e574044d641@nixpkgs.nixlore.dev>
In-Reply-To: <144711@nixpkgs.nixlore.dev>
References: <144711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144711/commits/1e574044d6415f4b7b14e3b295ac3c414aa6f9fb
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/phpbench/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/php-packages/phpbench/default.nix

diff --git a/pkgs/development/php-packages/phpbench/default.nix b/pkgs/development/php-packages/phpbench/default.nix
new file mode 100644
index 000000000000..1c1ddc67aab8
--- /dev/null
+++ b/pkgs/development/php-packages/phpbench/default.nix
@@ -0,0 +1,41 @@
+{ mkDerivation
+, fetchurl
+, makeWrapper
+, lib
+, php
+}:
+
+mkDerivation rec {
+  pname = "phpbench";
+  version = "1.1.3";
+
+  src = fetchurl {
+    url = "https://github.com/phpbench/phpbench/releases/download/${version}/phpbench.phar";
+    sha256 = "AsC9IORjTv7gryTUHJGcKAwIraxywod6PbDEs30P0h4=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    install -D "$src" "$out/libexec/phpbench/phpbench.phar"
+    makeWrapper "${php}/bin/php" "$out/bin/phpbench" \
+      --add-flags "$out/libexec/phpbench/phpbench.phar"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "PHP Benchmarking framework";
+    license = licenses.mit;
+    homepage = "https://github.com/phpbench/phpbench";
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index afcee93c3b21..2b62981e1aba 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -136,6 +136,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     deployer = callPackage ../development/php-packages/deployer { };
 
+    phpbench = callPackage ../development/php-packages/phpbench { };
+
     php-cs-fixer = callPackage ../development/php-packages/php-cs-fixer { };
 
     php-parallel-lint = callPackage ../development/php-packages/php-parallel-lint { };
