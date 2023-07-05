From: "Adam" <adam.szucsmatyas1@lastpass.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpExtensions.scrypt: init at 2.0.1
Date: Wed, 05 Jul 2023 13:05:09 +0000
Message-ID: <241689.patch.3d06106b521e@nixpkgs.nixlore.dev>
In-Reply-To: <241689@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689/commits/3d06106b521e6c88ca5c779b07931f3ebebda113
X-GitHub-Login: szucsitg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/php-packages/amqp/default.nix |  2 +-
 .../php-packages/scrypt/default.nix           | 26 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 ++
 3 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/php-packages/scrypt/default.nix

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index bc955553119b..f0a31f525c05 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -10,7 +10,7 @@ in buildPecl {
     owner = "php-amqp";
     repo = "php-amqp";
     rev = "v${version}";
-    sha256 = "sha256-CDhNDk78D15MtljbtyYj8euPnCruLZnc2NEHqXDX8HY=";
+    hash = "sha256-CDhNDk78D15MtljbtyYj8euPnCruLZnc2NEHqXDX8HY=";
   };
 
   buildInputs = [ rabbitmq-c ];
diff --git a/pkgs/development/php-packages/scrypt/default.nix b/pkgs/development/php-packages/scrypt/default.nix
new file mode 100644
index 000000000000..a6f719f7b4a8
--- /dev/null
+++ b/pkgs/development/php-packages/scrypt/default.nix
@@ -0,0 +1,26 @@
+{ buildPecl, lib, fetchFromGitHub }:
+
+let
+  version = "2.0.1";
+in buildPecl {
+  inherit version;
+
+  pname = "scrypt";
+
+  src = fetchFromGitHub {
+    owner = "DomBlack";
+    repo = "php-scrypt";
+    rev = "v${version}";
+    sha256 = "sha256-JUA8Do43Gmtc0ZWJHBtBzSQ+AhE5nGkiRg8gkVF+Cec=";
+  };
+
+  doCheck = true;
+  checkTarget = "test";
+
+  meta = with lib; {
+    changelog = "https://github.com/DomBlack/php-scrypt/releases/tag/${version}";
+    description = "Provides a wrapper to Colin Percival's scrypt implementation";
+    license = licenses.bsd2;
+    maintainers = teams.php.members ++ [ maintainers.szucsitg ] ;
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 2be6447f83be..9f470d4a550d 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -276,6 +276,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     relay = callPackage ../development/php-packages/relay { inherit php; };
 
+    scrypt = callPackage ../development/php-packages/scrypt { };
+
     smbclient = callPackage ../development/php-packages/smbclient { };
 
     snuffleupagus = callPackage ../development/php-packages/snuffleupagus { };
