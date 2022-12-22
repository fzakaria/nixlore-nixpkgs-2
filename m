From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Thu, 22 Dec 2022 18:21:15 +0000
Message-ID: <207187.rc1055738492@nixpkgs.nixlore.dev>
In-Reply-To: <207187.rc1055628282@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev> <207187.rc1055628282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#discussion_r1055738492
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -29,6 +43,17 @@ with lib;
>        '';
>      };
>  
> +    _module.assertAndWarn = mkOption {

So essentially move rename/reshape the `assertions`/`warnings` into `checks` and rename `assertAndWarn`?

Sounds good to me.

> but with opt-in triggering

So no help at all? I'm on board with that. It will be up to the user to fish the `_module.triggerChecks` out of any submodules and/or put it in front of some value within the submodule.

> If we manage to trigger the checks implicitly at some point

I can imagine helper functions and improvements to the `options` module argument to access (lists of?) submodules' `_module` value. (fyi, let's scope this out)

------

Should we add syntax sugar so users don't have to define `_module`, but rather this?

```nix
{ lib, config, ... }: {
  config = {
    # ...
  };
  checks = {  # new
    # ...
  };
}
```
