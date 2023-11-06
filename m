From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Mon, 06 Nov 2023 01:15:36 +0000
Message-ID: <260006.c1793931893@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#issuecomment-1793931893
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse, it would be great to allow the new [http_file_share](https://prosody.im/doc/modules/mod_http_file_share) module to replace [http_upload](https://modules.prosody.im/mod_http_upload) in the `xmppComplianceSuite` checks. Below is a suggestion of how it could be done. Should you prefer to leave it for another PR, I could also later rebase https://github.com/NixOS/nixpkgs/pull/171855 once this PR has been merged.

```diff
diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 2d1baab7fad4..9a3c782ac908 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -2,7 +2,7 @@
 let
   inherit (lib) isAttrs isBool isList isInt isString;
   inherit (lib) mkChangedOptionModule mkDefault mkEnableOption mkForce mkIf mkMerge mkOption mkRenamedOptionModule;
-  inherit (lib) all any attrValues boolToString concatStringsSep filterAttrs genAttrs hasPrefix listToAttrs literalExpression mapAttrsToList mdDoc optionals optionalAttrs optionalString types unique;
+  inherit (lib) all any attrValues boolToString concatStringsSep elem filterAttrs genAttrs hasPrefix listToAttrs literalExpression mapAttrsToList mdDoc optionals optionalAttrs optionalString types unique;
 
   config' = config;
   cfg = config.services.prosody;
@@ -514,12 +514,12 @@ in
 
     assertions =
       let
-        checkForModule = mod: b: any (e: e.module == mod) (attrValues b.components);
+        checkForModule = mods: b: any (e: elem e.module mods) (attrValues b.components);
         virtualHosts = filterAttrs (_: v: v.settings.enabled) cfg.virtualHosts;
 
         # ensure a given module (e.g. muc or http_upload) is applied or available to every virtual host
-        mkAssertion = module: message: {
-          assertion = cfg.xmppComplianceSuite -> checkForModule module cfg || all (checkForModule module) (attrValues virtualHosts);
+        mkAssertion = modules: message: {
+          assertion = cfg.xmppComplianceSuite -> checkForModule modules cfg || all (checkForModule modules) (attrValues virtualHosts);
           message = message + ''
 
             Having a server not XEP-0423-compliant might make your XMPP
```
