From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Thu, 16 Jul 2020 13:51:26 +0000
Message-ID: <92936.rc455801522@nixpkgs.nixlore.dev>
In-Reply-To: <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r455801522
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -90,43 +90,47 @@ in
> [...]
>    };
>  
> -  config = mkIf cfg.agent.enable {
> -    programs.gnupg.agent.pinentryFlavor = mkDefault defaultPinentryFlavor;
> +  config = mkMerge [
> +    # unconditionally set a default, so it can be used outside this
> +    # module (eg by yubikey-agent)
> +    { programs.gnupg.agent.pinentryFlavor = mkDefault defaultPinentryFlavor; }

you can just set a `default = defaultPinentryFlavor` in the options list above (https://github.com/NixOS/nixpkgs/pull/92936/files#diff-46c0e5e66d829e49bf18bc90891c2c90L72), and not use the `mkMerge` and the reformatting.
