From: "jrluis" <jrluis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use old versions of terraform
Date: Mon, 27 Feb 2023 14:06:27 +0000
Message-ID: <218617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218617
X-GitHub-Login: jrluis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

nixpkgs used to have many versions of terraform, but at some point in time, it started to have only the latests version of terraform.

We are managing around 50 terraform modules, with many versions of terraform being used, the code base is quite large (upwards of 200k lines of hcl), which makes it quite impossible to be always on the latest version.

I've tried to use an old version of nix pkgs, but the version of the nixpkgs repository that had terraform 1.0.0 is quite old, which causes compatibility issues with the latest nix version. Raising the following error:

```
direnv: loading ~/work/terraform-modules/stacks/gcp_rt_pipeline/1.1.0/.envrc
direnv: using flake
warning: Git tree '/Users/jrluis/work/terraform-modules' is dirty
warning: creating lock file '/Users/jrluis/work/terraform-modules/stacks/gcp_rt_pipeline/1.1.0/flake.lock'
warning: Git tree '/Users/jrluis/work/terraform-modules' is dirty
error: The option `warnings' does not exist. Definition values:
       - In `/nix/store/wbz50d6v9vwdw7h44x5sxiils14hpmdm-source/src/modules/services/redis.nix': [ ]
(use '--show-trace' to show detailed location information)
``` 

I've tried to find any guidance/docs on how to run the old versions of terraform, but found nothing that could help.

I'm currently running `nix (Nix) 2.10.3`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix version 2.10.3 
2. Create a flake with reference to nixpkgs "github:nixos/nixpkgs?rev=56f08c070d1e7bc170cce570a791a32089a3e8fa"
3. When activating a nix shell, it will output an error in the redis nix expression, halting the activation

### Expected behavior
To be able to install in a flake any terraform version to be able to support multiples versions of terraform code

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.14 MiB unpacked):
  /nix/store/d1nci0syj7sn38bz157z49z5p34yl1gz-nix-info
  /nix/store/dqwlzb1jb51padp3f09nj470kfy96yha-DarwinTools-1
copying path '/nix/store/dqwlzb1jb51padp3f09nj470kfy96yha-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/d1nci0syj7sn38bz157z49z5p34yl1gz-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218617
