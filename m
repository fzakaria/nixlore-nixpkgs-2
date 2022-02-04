From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] php.extensions.amqp: 1.11.0beta -> 1.11.0
Date: Fri, 04 Feb 2022 09:39:44 +0000
Message-ID: <158098.patch.b649d29c6e5a@nixpkgs.nixlore.dev>
In-Reply-To: <158098@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098/commits/b649d29c6e5af67540d6fb148a8cd65c0f6b3254
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/amqp/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index 0c4f170901d1..1ee8f61af0c0 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -1,10 +1,15 @@
-{ buildPecl, lib, rabbitmq-c }:
+{ buildPecl, lib, rabbitmq-c, fetchFromGitHub }:
 
-buildPecl {
+buildPecl rec {
   pname = "amqp";
+  version = "1.11.0";
 
-  version = "1.11.0beta";
-  sha256 = "sha256-HbVLN6fg2htYZgAFw+IhYHP+XN8j7cTLG6S0YHHOC14=";
+  src = fetchFromGitHub {
+    owner = "php-amqp";
+    repo = "php-amqp";
+    rev = "v${version}";
+    sha256 = "sha256-CDhNDk78D15MtljbtyYj8euPnCruLZnc2NEHqXDX8HY=";
+  };
 
   buildInputs = [ rabbitmq-c ];
 
