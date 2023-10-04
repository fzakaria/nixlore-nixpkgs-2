From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: add passthru.updateScript
Date: Wed, 04 Oct 2023 10:04:27 +0000
Message-ID: <258584.c1746549634@nixpkgs.nixlore.dev>
In-Reply-To: <258584@nixpkgs.nixlore.dev>
References: <258584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258584#issuecomment-1746549634
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why? Nix-update should work out of the box.

I tried nix-update but it seems unable to grab versions. I didn't look into why, since the git method worked fine.

Here's the output with no passthru.updateScript set:
```
$ git checkout upstream/master
$ nix-shell maintainers/scripts/update.nix --argstr package feedbackd
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/tom/src/nixpkgs/repo/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'

         at /home/tom/src/nixpkgs/repo/maintainers/scripts/update.nix:223:3:

          222|   '';
          223|   shellHook = ''
             |   ^
          224|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package with an attribute name `feedbackd` does not have a `passthru.updateScript` attribute defined.
```
Here's the output with passthru.updateScript set to nix-update-script
```
$ git diff
diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index 45da9c1afaa8..164e5a857d88 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -18,6 +18,7 @@
 , json-glib
 , libgudev
 , dbus
+, nix-update-script
 }:
 
 let
@@ -97,6 +98,8 @@ stdenv.mkDerivation rec {
     fi
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "A daemon to provide haptic (and later more) feedback on events";
     homepage = "https://source.puri.sm/Librem5/feedbackd";
$ nix-shell maintainers/scripts/update.nix --argstr package feedbackd
this derivation will be built:
  /nix/store/vzidvzh6wd9cgybfz5v2ajrzd2x08xbm-packages.json.drv
this path will be fetched (0.04 MiB download, 0.22 MiB unpacked):
  /nix/store/a95i9az6dg9j669r8sr1xzx991bnvz6w-nix-update-1.0.0
copying path '/nix/store/a95i9az6dg9j669r8sr1xzx991bnvz6w-nix-update-1.0.0' from 'https://cache.nixos.org'...
building '/nix/store/vzidvzh6wd9cgybfz5v2ajrzd2x08xbm-packages.json.drv'...

Going to be running update for following packages:
 - feedbackd-0.2.0

Press Enter key to continue...

Running update for:
 - feedbackd-0.2.0: UPDATING ...
 - feedbackd-0.2.0: ERROR

--- SHOWING ERROR LOG FOR feedbackd-0.2.0 ----------------------

Traceback (most recent call last):
  File "/nix/store/a95i9az6dg9j669r8sr1xzx991bnvz6w-nix-update-1.0.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/a95i9az6dg9j669r8sr1xzx991bnvz6w-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/__init__.py", line 287, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/a95i9az6dg9j669r8sr1xzx991bnvz6w-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 344, in update
    update_hash = update_version(
                  ^^^^^^^^^^^^^^^
  File "/nix/store/a95i9az6dg9j669r8sr1xzx991bnvz6w-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 285, in update_version
    new_version = fetch_latest_version(
                  ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a95i9az6dg9j669r8sr1xzx991bnvz6w-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/version/__init__.py", line 132, in fetch_latest_version
    raise VersionError(
nix_update.errors.VersionError: Please specify the version. We can only get the latest version from codeberg/crates.io/gitea/github/gitlab/notabug/pypi/savannah/sourcehut/rubygems projects right now


--- SHOWING ERROR LOG FOR feedbackd-0.2.0 ----------------------
The update script for feedbackd-0.2.0 failed with exit code 1
```
