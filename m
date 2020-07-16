From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Thu, 16 Jul 2020 14:20:32 +0000
Message-ID: <92936.rc455823607@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc455801522@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc455801522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r455823607
X-GitHub-Login: philandstuff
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

Huh, I just assumed there was some reason it wasn’t done that way originally (to avoid infinite recursion loops?) but if that works I can just do that. I’m fairly new to nixos modules and options and they scare me a bit 😰
