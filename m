From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: enable http3 when nginx package supports it
Date: Tue, 19 Oct 2021 12:24:07 +0000
Message-ID: <142205.patch.6f9808566ba7@nixpkgs.nixlore.dev>
In-Reply-To: <142205@nixpkgs.nixlore.dev>
References: <142205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142205/commits/6f9808566ba78a02086ced88ad9eb3f8d51400e3
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the only package with http3 support is nginxQuic,
so it's most certainly the users intention to enable http3
when using this package
---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 4 ++--
 pkgs/servers/http/nginx/generic.nix                        | 3 ++-
 pkgs/servers/http/nginx/quic.nix                           | 2 ++
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 7ee041d37211..18e89b52a3fb 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -3,7 +3,7 @@
 # has additional options that affect the web server as a whole, like
 # the user/group to run under.)
 
-{ lib, ... }:
+{ lib, config, ... }:
 
 with lib;
 {
@@ -182,7 +182,7 @@ with lib;
 
     http3 = mkOption {
       type = types.bool;
-      default = false;
+      default = config.services.nginx.package ? passthru.http3 && config.services.nginx.package.passthru.http3;
       description = ''
         Whether to enable HTTP 3.
         This requires using <literal>pkgs.nginxQuic</literal> package
diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index ecbf8071d611..66155848513a 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -21,6 +21,7 @@
 , preConfigure ? ""
 , postInstall ? null
 , meta ? null
+, passthru ? {}
 }:
 
 with lib;
@@ -140,7 +141,7 @@ stdenv.mkDerivation {
     mv $out/sbin $out/bin
   '';
 
-  passthru = {
+  passthru = passthru // {
     modules = modules;
     tests = {
       inherit (nixosTests) nginx nginx-auth nginx-etag nginx-pubhtml nginx-sandbox nginx-sso;
diff --git a/pkgs/servers/http/nginx/quic.nix b/pkgs/servers/http/nginx/quic.nix
index a6efda3bed7a..6690e13e4532 100644
--- a/pkgs/servers/http/nginx/quic.nix
+++ b/pkgs/servers/http/nginx/quic.nix
@@ -21,4 +21,6 @@ callPackage ./generic.nix args {
   ];
 
   version = "quic";
+
+  passthru.http3 = true;
 }
