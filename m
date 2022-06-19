From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: fix wireplumber with system-wide
Date: Sun, 19 Jun 2022 19:28:02 +0000
Message-ID: <178195.rc901148083@nixpkgs.nixlore.dev>
In-Reply-To: <178195.rc901063751@nixpkgs.nixlore.dev>
References: <178195@nixpkgs.nixlore.dev> <178195.rc901063751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178195#discussion_r901148083
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -37,11 +37,19 @@ in
>      environment.systemPackages = [ cfg.package ];
>  
>      environment.etc."wireplumber/main.lua.d/80-nixos.lua" = lib.mkIf (!pwUsedForAudio) {
> -     text = ''
> +      text = ''

Indeed it was intentional. I copy/pasted this block and noticed it was off. Thanks for the quick review.
