From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Wed, 24 Feb 2021 17:16:32 +0000
Message-ID: <114000.rc582146920@nixpkgs.nixlore.dev>
In-Reply-To: <114000.rc580440939@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.rc580440939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r582146920
X-GitHub-Login: worldofpeace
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

@michaelpj I still think there could be users that want the breeze-plymouth theme?
