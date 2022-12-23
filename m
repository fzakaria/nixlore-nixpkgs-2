From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/nginx: add regression test for https://github.com/NixOS/nixpkgs/issues/207409
Date: Fri, 23 Dec 2022 13:03:18 +0000
Message-ID: <207413.patch.c00e3a08cc25@nixpkgs.nixlore.dev>
In-Reply-To: <207413@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413/commits/c00e3a08cc25d8f9ce431e900210196b54417e14
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nginx.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index 73f1133bd6ca..2bba06080fdb 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -59,6 +59,13 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         services.nginx.package = pkgs.nginxMainline;
       };
 
+      # configuration validation must not fail when configuration references
+      # unreachable hostnames, https://github.com/NixOS/nixpkgs/issues/207409
+      specialisation.configValidationRegression.configuration = {
+        services.nginx.virtualHosts."1.my.test".locations."/".proxyPass = "http://some.other.domain";
+        services.nginx.upstreams."yay".servers."1.2.3.4:3000" = {};
+      };
+
       specialisation.reloadWithErrorsSystem.configuration = {
         services.nginx.package = pkgs.nginxMainline;
         services.nginx.virtualHosts."hello".extraConfig = "access_log /does/not/exist.log;";
