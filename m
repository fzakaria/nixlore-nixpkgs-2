From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atop: Fix regression in enabling atop units
Date: Sat, 08 Jul 2023 13:24:26 +0000
Message-ID: <240774.rc1257267205@nixpkgs.nixlore.dev>
In-Reply-To: <240774.rc1256421430@nixpkgs.nixlore.dev>
References: <240774@nixpkgs.nixlore.dev> <240774.rc1256421430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240774#discussion_r1257267205
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atop.nix b/nixos/modules/programs/atop.nix
> @@ -123,11 +123,11 @@ in
>        boot.extraModulePackages = [ (lib.mkIf cfg.netatop.enable cfg.netatop.package) ];
>        systemd =
>          let
> -          mkSystemd = type: cond: name: restartTriggers: {
> -            ${name} = lib.mkIf cond {
> +          mkSystemd = type: cond: name: restartTriggers: otherSystemdOptions: {

Thanks for the review. I agree that it would be cleaner to avoid this extra otherSystemdOptions parameter and I have attached an updated commit for your review.
