From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/64] rabbitmq-server: fix misspellings and "gonna"
Date: Thu, 12 May 2022 06:18:20 +0000
Message-ID: <172663.patch.8307fe3c03fd@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/8307fe3c03fd4061fa281e635a47e9136a492d56
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/amqp/rabbitmq-server/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index c59d53897fcb..0ab869153aef 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -61,16 +61,16 @@ stdenv.mkDerivation rec {
     # rabbitmq-env calls to sed/coreutils, so provide everything early
     sed -i $out/sbin/rabbitmq-env -e '2s|^|PATH=${runtimePath}\''${PATH:+:}\$PATH/\n|'
 
-    # We know exactly where rabbitmq is gonna be, so we patch that into the env-script.
+    # We know the output directory, so we patch that into the env-script.
     # By doing it early we make sure that auto-detection for this will
     # never be executed (somewhere below in the script).
     sed -i $out/sbin/rabbitmq-env -e "2s|^|RABBITMQ_SCRIPTS_DIR=$out/sbin\n|"
 
-    # there’s a few stray files that belong into share
+    # there are a few stray files that belong in share/
     mkdir -p $doc/share/doc/rabbitmq-server
     mv $out/LICENSE* $doc/share/doc/rabbitmq-server
 
-    # and an unecessarily copied INSTALL file
+    # and an unnecessarily copied INSTALL file
     rm $out/INSTALL
   '';
 
