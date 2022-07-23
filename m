From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sat, 23 Jul 2022 04:37:48 +0000
Message-ID: <169116.rc928076662@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r928076662
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -135,6 +135,13 @@ let
>    };
>  
>  in {
> +  options.boot.initrd.environment.etc = mkOption {
> +    visible = false;
> +    default = {};
> +    type = options.environment.etc.type;

Before merging: How should we share this type, if at all? This way does not work when building the nixos manual, though it was awfully convenient for developing the feature.
