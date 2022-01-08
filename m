From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: ensure web servers using certs can access them
Date: Sat, 08 Jan 2022 13:52:19 +0000
Message-ID: <153942.r847157470@nixpkgs.nixlore.dev>
In-Reply-To: <153942@nixpkgs.nixlore.dev>
References: <153942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153942#pullrequestreview-847157470
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for doing this PR! I have found an issue however.

It's not always the case that the group of the certs will match the group of the service using them. Consider when you have multiple services using one cert (wildcard cert for many endpoints). In that case, you would assign the user of the service to the "acme" group, and leave the cert's group unchanged.

Here's a patch for the test suite that works on master but fails on this branch:

```patch
diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 0dd7743c52b..2dd06a50f40 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -54,15 +54,15 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
     baseConfig = { nodes, config, specialConfig ? {} }: lib.mkMerge [
       {
         security.acme = {
-          defaults = (dnsConfig nodes) // {
-            inherit group;
-          };
+          defaults = (dnsConfig nodes);
           # One manual wildcard cert
           certs."example.test" = {
             domain = "*.example.test";
           };
         };
 
+        users.users."${config.services."${server}".user}".extraGroups = ["acme"];
+
         services."${server}" = {
           enable = true;
           virtualHosts = {
@@ -252,15 +252,15 @@ in {
       } // (let
         baseCaddyConfig = { nodes, config, ... }: {
           security.acme = {
-            defaults = (dnsConfig nodes) // {
-              group = config.services.caddy.group;
-            };
+            defaults = (dnsConfig nodes);
             # One manual wildcard cert
             certs."example.test" = {
               domain = "*.example.test";
             };
           };
 
+          users.users."${config.services.caddy.user}".extraGroups = ["acme"];
+
           services.caddy = {
             enable = true;
             virtualHosts."a.exmaple.test" = {

```

This assertion will need to check if _any_ of the service's available groups match the cert's group, especially if it's going to fail the build rather than generate a warning.

I think this patch should be added to this PR too, since it will inherently make the test suite test both cases. The general tests already set specific cert groups, so making the server-specific tests use the extraGroups method covers this case.
