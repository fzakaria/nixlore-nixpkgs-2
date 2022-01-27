From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Thu, 27 Jan 2022 00:46:05 +0000
Message-ID: <156858.rc793166936@nixpkgs.nixlore.dev>
In-Reply-To: <156858.rc793165682@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev> <156858.rc793165682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#discussion_r793166936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -12,11 +12,7 @@ in
> [...]
>    options = {
>  
> -    security.polkit.enable = mkOption {
> -      type = types.bool;
> -      default = true;
> -      description = "Whether to enable PolKit.";
> -    };
> +    security.polkit.enable = mkEnableOption "enable PolKit";

Thanks, fixed.
