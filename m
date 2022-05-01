From: "Mike Playle" <mike@mythik.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmq-server: Don't look for plugins in the store path
Date: Sun, 01 May 2022 12:31:13 +0000
Message-ID: <171126.patch.79dfbe2f1abe@nixpkgs.nixlore.dev>
In-Reply-To: <171126@nixpkgs.nixlore.dev>
References: <171126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171126/commits/79dfbe2f1abe7d6057ea68932ea4293d38f23660
X-GitHub-Login: MikePlayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default RabbitMQ searches for plugins in its store path. This can
only work for plugins which are built as part of the server, because
the store is immutable and other packages are not allowed to install
files there.

This change sets the plugin search path to point into the overlying
symlinkJoined layer, so that out-of-tree plugins can be built,
packaged and installed independently.
---
 pkgs/servers/amqp/rabbitmq-server/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index 37e6f1fd2430..55a5cc2086fb 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -66,6 +66,10 @@ stdenv.mkDerivation rec {
     # never be executed (somewhere below in the script).
     sed -i $out/sbin/rabbitmq-env -e "2s|^|RABBITMQ_SCRIPTS_DIR=$out/sbin\n|"
 
+    # Tell RabbitMQ to look for plugins in a location where other packages
+    # are allowed to install files.
+    sed -i $out/sbin/rabbitmq-env -e "2s|^|RABBITMQ_PLUGINS_DIR=/plugins\n|"
+
     # there’s a few stray files that belong into share
     mkdir -p $doc/share/doc/rabbitmq-server
     mv $out/LICENSE* $doc/share/doc/rabbitmq-server
