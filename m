From: =?utf-8?b?TWFyaXVzeiBgc2hkYCBHbGl3acWEc2tp?= <shd@nawia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.phpactor: init at 0.17.2
Date: Mon, 20 Dec 2021 09:28:33 +0000
Message-ID: <151400.patch.7325d64d707f@nixpkgs.nixlore.dev>
In-Reply-To: <151400@nixpkgs.nixlore.dev>
References: <151400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151400/commits/7325d64d707f3db6a64e299de63da782f3c520fc
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/phpactor/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  4 ++-
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/php-packages/phpactor/default.nix

diff --git a/pkgs/development/php-packages/phpactor/default.nix b/pkgs/development/php-packages/phpactor/default.nix
new file mode 100644
index 000000000000..627c05db3e16
--- /dev/null
+++ b/pkgs/development/php-packages/phpactor/default.nix
@@ -0,0 +1,28 @@
+{ mkDerivation, fetchFromGitHub, lib, composer, git }:
+let
+  pname = "phpactor";
+  version = "0.17.2";
+in
+mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "phpactor";
+    repo = "phpactor";
+    rev = "0.17.2";
+    sha256 = "sha256-rEpuWToVU7qDLd68qSpMy9SDAOyOUEzFP04E6CU4DM4=";
+  };
+
+  nativeBuildInputs = [ composer git ];
+
+  installPhase = ''
+    export HOME=$(mktemp -d)
+    composer install
+  '';
+
+  meta = with lib; {
+    description = "This project aims to provide heavy-lifting refactoring and introspection tools which can be used standalone or as the backend for a text editor to provide intelligent code completion.";
+    license = licenses.mit;
+    homepage = "https://github.com/phpactor/phpactor";
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 76ca0c8252cf..dd30b9af1df4 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -133,13 +133,15 @@ lib.makeScope pkgs.newScope (self: with self; {
   php = phpPackage;
 
   # This is a set of interactive tools based on PHP.
-  tools = {
+  tools = rec {
     box = callPackage ../development/php-packages/box { };
 
     composer = callPackage ../development/php-packages/composer { };
 
     deployer = callPackage ../development/php-packages/deployer { };
 
+    phpactor = callPackage ../development/php-packages/phpactor { inherit composer; };
+
     php-cs-fixer = callPackage ../development/php-packages/php-cs-fixer { };
 
     php-parallel-lint = callPackage ../development/php-packages/php-parallel-lint { };
