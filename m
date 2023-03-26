From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.nix-daemon: refactor into mkRemoteBuilderDesc
Date: Sun, 26 Mar 2023 17:59:26 +0000
Message-ID: <189837.rc1148607272@nixpkgs.nixlore.dev>
In-Reply-To: <189837.patch.4d08f429b868@nixpkgs.nixlore.dev>
References: <189837@nixpkgs.nixlore.dev> <189837.patch.4d08f429b868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189837#discussion_r1148607272
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/nix-daemon.nix b/lib/tests/nix-daemon.nix
> @@ -0,0 +1,45 @@
> [...]
> +        modules = [
> +          nixConfModule
> +          ({config,...}@args:  {
> +            options = {
> +              buildMachines = lib.mkOption {
> +
> +                description = lib.mdDoc ''PlaceHolder'';
> +                type = lib.types.submodule (import ../../nixos/modules/services/misc/remote-builder.nix (args // { isNixAtLeastPre24 = true; }));

```suggestion
                type = lib.types.submodule {
                  imports = [ ../../nixos/modules/services/misc/remote-builder.nix ];
                  nixVersion = config.nix.package.version;
                };
```

This way you don't have to call the module, and the module system can pass its own `config` parameter to the submodule, so that the submodule works.

I think it'd be nicer to a value into a `nixVersion` option than `isNixAtLeastPre24` because the latter probably won't be sufficient in the future.
