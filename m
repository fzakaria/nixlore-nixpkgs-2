From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos/pam: rework of the entire module
Date: Fri, 04 Dec 2020 20:01:25 +0000
Message-ID: <105319.rc536347773@nixpkgs.nixlore.dev>
In-Reply-To: <105319.patch.c4f6ea697c48@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev> <105319.patch.c4f6ea697c48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319#discussion_r536347773
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
> @@ -286,13 +289,82 @@ in {
> [...]
> +      utils.pam.mkPamModule {
> +        name = pamModName;
> +        mkSvcConfigCondition = svcCfg: cfg.enable && svcCfg.modules.${pamModName}.enable;
> +
> +        mkModuleOptions = global: {
> +          enable = mkOption {
> +            type = types.bool;
> +            default = if global then true else pamModCfg.enable;

```suggestion
        mkSvcConfigCondition = svcCfg: svcCfg.modules.${pamModName}.enable;

        mkModuleOptions = global: {
          enable = mkOption {
            type = types.bool;
            default = if global then cfg.enable else pamModCfg.enable;
```
Should we do this instead?
