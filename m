From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmq-server: 3.10.8 -> 3.11.6
Date: Wed, 09 Nov 2022 01:29:25 +0000
Message-ID: <200315.patch.91f177de5958@nixpkgs.nixlore.dev>
In-Reply-To: <200315@nixpkgs.nixlore.dev>
References: <200315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200315/commits/91f177de59584964b0d25747d50946dbdf1116ab
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/rabbitmq/rabbitmq-server/releases/tag/v3.11.0
- https://github.com/rabbitmq/rabbitmq-server/releases/tag/v3.11.1
- https://github.com/rabbitmq/rabbitmq-server/releases/tag/v3.11.2
- https://github.com/rabbitmq/rabbitmq-server/releases/tag/v3.11.3
- https://github.com/rabbitmq/rabbitmq-server/releases/tag/v3.11.4
- https://github.com/rabbitmq/rabbitmq-server/releases/tag/v3.11.5
- https://github.com/rabbitmq/rabbitmq-server/releases/tag/v3.11.6
---
 pkgs/servers/amqp/rabbitmq-server/default.nix | 9 ++++++---
 pkgs/top-level/all-packages.nix               | 3 +--
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index b38a3147b585..dc47265ce4f3 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -38,12 +38,12 @@ in
 
 stdenv.mkDerivation rec {
   pname = "rabbitmq-server";
-  version = "3.10.8";
+  version = "3.11.6";
 
   # when updating, consider bumping elixir version in all-packages.nix
   src = fetchurl {
     url = "https://github.com/rabbitmq/rabbitmq-server/releases/download/v${version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-kDt2HuVBw88zdFBsDXHNgCVDkvWMVeAzrIzj68+NOyk=";
+    hash = "sha256-gwLr5oXviZdgNxUpEezqNT+0n6Blt6RlHMe4+OZjFDc=";
   };
 
   nativeBuildInputs = [ unzip xmlto docbook_xml_dtd_45 docbook_xsl zip rsync python3 ];
@@ -52,7 +52,10 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "man" "doc" ];
 
-  installFlags = [ "PREFIX=$(out)" "RMQ_ERLAPP_DIR=$(out)" ];
+  installFlags = [
+    "PREFIX=${placeholder "out"}"
+    "RMQ_ERLAPP_DIR=${placeholder "out"}"
+  ];
   installTargets = [ "install" "install-man" ];
 
   preBuild = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0270750dbf84..253dfd5f7eed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24863,8 +24863,7 @@ with pkgs;
 
   rabbitmq-server = callPackage ../servers/amqp/rabbitmq-server {
     inherit (darwin.apple_sdk.frameworks) AppKit Carbon Cocoa;
-    elixir = elixir_1_12;
-    erlang = erlang.override { opensslPackage = openssl_1_1; };
+    elixir = elixir_1_14;
   };
 
   radicale2 = callPackage ../servers/radicale/2.x.nix { };
