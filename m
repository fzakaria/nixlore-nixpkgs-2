From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] php.extensions.amqp: 1.11.0beta -> 1.11.0
Date: Sat, 24 Dec 2022 18:36:42 +0000
Message-ID: <207605.patch.0dcce69be6bc@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605/commits/0dcce69be6bca6e3bac7713567c917a7af52756a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/amqp/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index 0c4f170901d1..bc955553119b 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -1,16 +1,24 @@
-{ buildPecl, lib, rabbitmq-c }:
+{ buildPecl, lib, rabbitmq-c, fetchFromGitHub }:
 
-buildPecl {
+let
+  version = "1.11.0";
+in buildPecl {
+  inherit version;
   pname = "amqp";
 
-  version = "1.11.0beta";
-  sha256 = "sha256-HbVLN6fg2htYZgAFw+IhYHP+XN8j7cTLG6S0YHHOC14=";
+  src = fetchFromGitHub {
+    owner = "php-amqp";
+    repo = "php-amqp";
+    rev = "v${version}";
+    sha256 = "sha256-CDhNDk78D15MtljbtyYj8euPnCruLZnc2NEHqXDX8HY=";
+  };
 
   buildInputs = [ rabbitmq-c ];
 
   AMQP_DIR = rabbitmq-c;
 
   meta = with lib; {
+    changelog = "https://github.com/php-amqp/php-amqp/releases/tag/v${version}";
     description = "PHP extension to communicate with any AMQP compliant server";
     license = licenses.php301;
     homepage = "https://github.com/php-amqp/php-amqp";
