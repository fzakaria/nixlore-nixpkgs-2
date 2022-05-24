From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: magic-wormhole-transit-relay: Cannot get environment
Date: Tue, 24 May 2022 05:30:52 +0000
Message-ID: <164775.c1135427949@nixpkgs.nixlore.dev>
In-Reply-To: <164775@nixpkgs.nixlore.dev>
References: <164775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164775#issuecomment-1135427949
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this as well, but for `magic-wormhole-mailbox-server` (similar pkgs though) thanks for raising it up @piegamesde 

Seems like it might be related to the changes from: https://github.com/NixOS/nixpkgs/pull/172113

Specifically the inclusion of `trial` to the tests (https://github.com/SuperSandro2000/nixpkgs/blob/9d976822edfe7935848da53a9d915fac434f1975/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix#L37) since like you mentioned @piegamesde disabling the checks `doCheck = false;` seems to sidestep the error.

According to the docs for twisted this `dropin.cache` should be recreated each time you update your python packages: https://docs.twistedmatrix.com/en/twisted-22.4.0/core/howto/plugin.html#plugin-caching . From what I can tell right now that `dropin.cache` lives in two drvs: `twisted` and `magic-wormhole-transit-relay` in this scenario

Additionally it seems to only be a problem when installing `magic-wormhole-transit-relay` via `python.withPackages`

Installing it via the drv directly seems to work ok off `master`:

```
$ export NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/512c5114ce24a630210b3101b82b689048616dc8.tar.gz
$ nix-shell -p python39Packages.magic-wormhole-mailbox-server
```

info:
```
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/b6h515x8rgk3bph6mydhbfl4pmgwjhhc-nix-info
copying path '/nix/store/b6h515x8rgk3bph6mydhbfl4pmgwjhhc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-27-generic, Ubuntu, 20.04.3 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(rherna): `"nixpkgs-22.05pre363562.30d3d79b7d3"`
 - nixpkgs: `/nix/store/1fy9mqpkrlz74v1m6ki80jr7i7cbjdl3-source`
```
