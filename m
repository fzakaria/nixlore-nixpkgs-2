From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Tue, 14 Jun 2022 22:01:07 +0000
Message-ID: <177672.rc897357384@nixpkgs.nixlore.dev>
In-Reply-To: <177672.patch.c9fea8c03cd7@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev> <177672.patch.c9fea8c03cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#discussion_r897357384
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -157,6 +175,46 @@ in
> [...]
> +        Ignored when `nixpkgs.pkgs` is set.
> +      '';
> +    };
> +
> +    buildSystem = mkOption {
> +      type = types.either types.str types.attrs; # TODO utilize lib.systems.parsedPlatform
> +      default = cfg.hostSystem;
> +      example = "x86_64-linux";

```suggestion
      example = { system = "aarch64-linux"; config = "aarch64-unknown-linux-gnu"; };
```
