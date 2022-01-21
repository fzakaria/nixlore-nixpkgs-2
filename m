From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/container-config: Only use `true` as fallback
Date: Fri, 21 Jan 2022 14:13:26 +0000
Message-ID: <155962.rc789690776@nixpkgs.nixlore.dev>
In-Reply-To: <155962.rc789635273@nixpkgs.nixlore.dev>
References: <155962@nixpkgs.nixlore.dev> <155962.rc789635273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155962#discussion_r789690776
X-GitHub-Login: roberth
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

This doesn't seem to be about bootloaders at all.

I'll assume that the line in `container-config.nix` is really only about evading an unnecessary warning and not closure size as well.
