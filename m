From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Add option to control sd image expansion on boot.
Date: Mon, 20 Jul 2020 21:41:23 +0000
Message-ID: <91955.rc457707796@nixpkgs.nixlore.dev>
In-Reply-To: <91955@nixpkgs.nixlore.dev>
References: <91955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91955#discussion_r457707796
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -203,7 +211,7 @@ in
>        '';
>      }) {};
>  
> -    boot.postBootCommands = ''
> +    boot.postBootCommands = if config.sdImage.expandOnBoot then ''

Might be better to use `mkIf config.sdImage.expandOnBoot` here.
