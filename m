From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update-python-libraries: Add support for fetchgit, package can deny bulk updates, and more robust hash matching
Date: Fri, 24 Feb 2023 22:00:10 +0000
Message-ID: <216135.rc1117717099@nixpkgs.nixlore.dev>
In-Reply-To: <216135.rc1116597443@nixpkgs.nixlore.dev>
References: <216135@nixpkgs.nixlore.dev> <216135.rc1116597443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216135#discussion_r1117717099
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
> @@ -20,9 +21,26 @@
>  from packaging.version import Version as _Version
>  from packaging.version import InvalidVersion
>  from packaging.specifiers import SpecifierSet
> +from typing import Optional, Any
>  import collections
>  import subprocess
>  
> +BLOCKLIST = {

```diff
diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index e1139ecf1b1..8764eca6ab9 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -164,6 +164,8 @@ buildPythonPackage rec {
     "wandb"
   ];
 
+  passthru.skipBulkUpdate = true;
+
   meta = with lib; {
     description = "A CLI and library for interacting with the Weights and Biases API";
     homepage = "https://github.com/wandb/wandb";
```

```
❯ maintainers/scripts/update-python-libraries --target minor --commit --use-pkgs-prefix pkgs/development/python-modules/wandb/default.nix
INFO:root:Updating packages...
WARNING:root:Path /home/hexa/git/nixos/python-updater/pkgs/development/python-modules/wandb/default.nix: Bulk update skipped for wandb
INFO:root:Finished updating packages.
INFO:root:Using python3Packages. prefix for commits
INFO:root:Committing updates...
INFO:root:Finished committing updates
INFO:root:0 package(s) updated
```
