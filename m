From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/container-config: Only use `true` as fallback
Date: Fri, 21 Jan 2022 13:14:52 +0000
Message-ID: <155962.rc789647929@nixpkgs.nixlore.dev>
In-Reply-To: <155962.rc789635273@nixpkgs.nixlore.dev>
References: <155962@nixpkgs.nixlore.dev> <155962.rc789635273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155962#discussion_r789647929
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/container-config.nix b/nixos/modules/virtualisation/container-config.nix
> @@ -18,7 +18,7 @@ with lib;
>      services.openssh.startWhenNeeded = mkDefault true;
>  
>      # Shut up warnings about not having a boot loader.
> -    system.build.installBootLoader = "${pkgs.coreutils}/bin/true";
> +    system.build.installBootLoader = lib.mkDefault "${pkgs.coreutils}/bin/true";

I lack the domain knowledge about containers but that does not make sense to me. Either containers do not use bootloaders and then `boot.loader.initScript.enable` should not be used in them, which means the conflict actually warns us about nonsensical configuration. Or it makes sense to build container ¿images? with bootloader (e.g. ¿so that the same image can be used on real machine?), in which case `mkForce` would harmfully prevent this use case.
