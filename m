From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: add settings option to supersede configFile
Date: Tue, 09 Jun 2020 13:19:57 +0000
Message-ID: <89781.rc437410467@nixpkgs.nixlore.dev>
In-Reply-To: <89781.patch.f1a4b100fd19@nixpkgs.nixlore.dev>
References: <89781@nixpkgs.nixlore.dev> <89781.patch.f1a4b100fd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89781#discussion_r437410467
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -4,18 +4,58 @@ with lib;
> [...]
> +    };
> +
>      configFile = mkOption {
>        type = types.path;
>        example = literalExample "\"\${pkgs.corerad}/etc/corerad/corerad.toml\"";
> -      description = "Path to CoreRAD TOML configuration file.";
> +      description =
> +        "Path to CoreRAD TOML configuration file. Ignored if settings is in use.";

This should be the other way around: If `configFile` is set, `settings` should be ignored. This allows people to override whatever is auto-generated if desired. The best way to do this is by assigning
```nix
{
  services.corerad.configFile = mkDefault (writeTOML "corerad.toml" cfg.settings);
}
```
