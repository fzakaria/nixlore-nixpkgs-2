From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Wed, 24 Feb 2021 16:17:49 +0000
Message-ID: <114000.rc582098680@nixpkgs.nixlore.dev>
In-Reply-To: <114000.rc580440939@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.rc580440939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r582098680
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -47,15 +47,15 @@ in
>        };
>  
>        themePackages = mkOption {
> -        default = [ nixosBreezePlymouth ];
> +        default = [ ] ++ lib.optional (cfg.theme == "breeze") nixosBreezePlymouth;

We could just take this opportunity to get rid of `nixosBreezePlymouth` (I made it). It only exists so there was a default theme that actually displayed the logo and name nicely. If the bgrt theme works for this purpose we can kill it.
