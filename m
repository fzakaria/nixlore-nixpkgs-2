From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation-script: add option to diff system on user activation
Date: Wed, 05 Apr 2023 17:11:19 +0000
Message-ID: <208902.rc1158797398@nixpkgs.nixlore.dev>
In-Reply-To: <208902.rc1060845646@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev> <208902.rc1060845646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902#discussion_r1158797398
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -200,6 +206,11 @@ in
>    config = {
>      system.activationScripts.stdio = ""; # obsolete
>  
> +    system.activationScripts.diff = lib.mkIf config.system.showSystemDiffOnRebuild ''
> +      if [[ -e /run/current-system ]]; then
> +        ${config.nix.package}/bin/nix store diff-closures /run/current-system "$systemConfig"

Alternatively, I don't think using `nix-diff` is a problem at all, Haskell is not problematic for closure size:

```
❯ nix build nixpkgs#nix-diff
❯ nix path-info -Sh ./result
/nix/store/yd078i1jkcps24hh2kxgq1gywq93x3cf-nix-diff-1.0.19	 42.2M
```
