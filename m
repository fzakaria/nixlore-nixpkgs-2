From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/airsonic: make path to war file and jre configurable
Date: Thu, 26 Aug 2021 17:23:37 +0000
Message-ID: <135709.rc696833869@nixpkgs.nixlore.dev>
In-Reply-To: <135709.patch.1e7381a83b25@nixpkgs.nixlore.dev>
References: <135709@nixpkgs.nixlore.dev> <135709.patch.1e7381a83b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135709#discussion_r696833869
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -82,6 +82,25 @@ in {
> [...]
>        };
>  
> +      jre = mkOption {
> +        type = types.package;
> +        default = pkgs.jre8;
> +        defaultText = "pkgs.jre8";
> +        description = ''
> +          jre package to use.

super nits:

```suggestion
        defaultText = literalExample "pkgs.jre8";
        description = ''
          JRE package to use.
```
