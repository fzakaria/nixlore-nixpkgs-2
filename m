From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/krb5: allow lists in configuration
Date: Sat, 22 Aug 2020 05:43:55 +0000
Message-ID: <89748.c678598836@nixpkgs.nixlore.dev>
In-Reply-To: <89748@nixpkgs.nixlore.dev>
References: <89748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89748#issuecomment-678598836
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heinic I'm sorry for sleeping on this for so long.  Your work looks good to me.  I'm not sure why the @GrahamcOfBorg command didn't work but I ran the tests locally, and it seems fine.
```
~/.nix-defexpr/nixpkgs pr-upstream-89748 eqyiel@hoshijiro
❯ git log -1
commit 2b694b1e9f69ba8053bb7006337b051154c44e86 (HEAD -> pr-upstream-89748)
Author: Nico Heitmann <nico.heitmann01@gmx.de>
Date:   Sun Jun 7 16:10:35 2020 +0200

    nixos/krb5: output lists as multiple config entries

    Fixes #89626

~/.nix-defexpr/nixpkgs pr-upstream-89748 eqyiel@hoshijiro
❯ nix-build nixos/tests/krb5/example-config.nix -I nixpkgs=$HOME/.nix-defexpr/nixpkgs

~/.nix-defexpr/nixpkgs pr-upstream-89748 eqyiel@hoshijiro
❯ nix-build nixos/tests/krb5/deprecated-config.nix -I nixpkgs=$HOME/.nix-defexpr/nixpkgs
```
Ideally `cfg.realms` would be `types.attrsOf types.submodule` with all the possible keys defined but I'm not confident that [this list](https://web.mit.edu/kerberos/krb5-1.12/doc/admin/conf_files/kdc_conf.html#kdc-realms) is exhaustive for both Heimdal and MIT Kerberos.

I think a reasonable compromise would be to change the snapshot test so that it covers list serialisation.

Would you mind making a change like this?
```diff
diff --git a/nixos/tests/krb5/example-config.nix b/nixos/tests/krb5/example-config.nix
index be195b51393..e2e10a9fda8 100644
--- a/nixos/tests/krb5/example-config.nix
+++ b/nixos/tests/krb5/example-config.nix
@@ -18,7 +18,10 @@ import ../make-test-python.nix ({ pkgs, ...} : {
         realms = {
           "ATHENA.MIT.EDU" = {
             admin_server = "athena.mit.edu";
-            kdc = "athena.mit.edu";
+            kdc = [
+              "athena01.mit.edu"
+              "athena02.mit.edu"
+            ];
           };
         };
         domain_realm = {
@@ -65,7 +68,8 @@ import ../make-test-python.nix ({ pkgs, ...} : {
       [realms]
         ATHENA.MIT.EDU = {
           admin_server = athena.mit.edu
-          kdc = athena.mit.edu
+          kdc = athena01.mit.edu
+          kdc = athena02.mit.edu
         }

       [domain_realm]
```
