From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Fri, 14 Oct 2022 20:33:37 +0000
Message-ID: <195521.rc996125417@nixpkgs.nixlore.dev>
In-Reply-To: <195521.patch.efd67692749b@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev> <195521.patch.efd67692749b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#discussion_r996125417
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -6,6 +6,14 @@ let
>    cfg = config.programs.steam;
>  
>    steam = pkgs.steam.override {
> +    extraPkgs = pkgs: [

I feel like this should be done inside of the `fhsenv.nix` file, and not through `extraPkgs`. As this option is used by people to override and add extra packages on their end. So this change would get overwritten when someone does `steam.override { extraPkgs = (pkgs: ...); }` themselves.
