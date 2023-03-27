From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phpbench: init at 1.2.10
Date: Mon, 27 Mar 2023 09:25:08 +0000
Message-ID: <223365.patch.7fd70e297c2c@nixpkgs.nixlore.dev>
In-Reply-To: <223365@nixpkgs.nixlore.dev>
References: <223365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223365/commits/7fd70e297c2c103016c1d9b60de7508b91a96a85
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/phpbench/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/misc/phpbench/default.nix

diff --git a/pkgs/development/tools/misc/phpbench/default.nix b/pkgs/development/tools/misc/phpbench/default.nix
new file mode 100644
index 000000000000..56592378c328
--- /dev/null
+++ b/pkgs/development/tools/misc/phpbench/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, makeBinaryWrapper, lib, php }:
+
+stdenv.mkDerivation rec {
+  pname = "phpbench";
+  version = "1.2.10";
+
+  src = fetchurl {
+    url = "https://github.com/phpbench/phpbench/releases/download/${version}/phpbench.phar";
+    hash = "sha256-pdgeUvlBp3JtR7+OR+LnXaBQlPq/Mnfpzhtds4h9UOQ=";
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
+    install -D $src $out/libexec/phpbench/phpbench.phar
+    makeWrapper ${php}/bin/php $out/bin/phpbench \
+      --add-flags "$out/libexec/phpbench/phpbench.phar"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/phpbench/phpbench/blob/${version}/CHANGELOG.md";
+    description = "PHP Benchmarking framework";
+    homepage = "https://github.com/phpbench/phpbench";
+    license = licenses.mit;
+    maintainers = with maintainers; [ drupol ] ++ teams.php.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 489e3d50e00c..1f7514d3f80b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17232,6 +17232,8 @@ with pkgs;
 
   ansible-doctor = with python3.pkgs; toPythonApplication ansible-doctor;
 
+  phpbench = callPackage ../development/tools/misc/phpbench { php = php80; };
+
   phpunit = callPackage ../development/tools/misc/phpunit { };
 
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
