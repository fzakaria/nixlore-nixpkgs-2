From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: fix missing stateVersion and default pkg
Date: Mon, 27 Mar 2023 20:21:41 +0000
Message-ID: <223439.rc1149751714@nixpkgs.nixlore.dev>
In-Reply-To: <223439.rc1149750553@nixpkgs.nixlore.dev>
References: <223439@nixpkgs.nixlore.dev> <223439.rc1149750553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223439#discussion_r1149751714
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -60,7 +60,7 @@ in
>  
>      package = mkOption {
>        # TODO: when 23.05 is released and if Garage 0.9 is the default, put a stateVersion check.
> -      default = if versionAtLeast stateVersion "23.05" then pkgs.garage_0_8_0
> +      default = if versionAtLeast config.system.stateVersion "23.05" then pkgs.garage_0_8

No no, no worries. It's just this 0.x versioning makes me confused sometimes whether 0.8 -> 0.9 is like 8.0 -> 9.0 or 0.8.0 -> 0.8.1 is 8.1 -> 8.2 which is a minor bump and all that stuff.
We are fine with 0.8.x in fact. Apologies (I'm tired :D).
