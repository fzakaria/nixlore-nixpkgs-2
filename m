From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add exec, eachSystem, mkApp functions
Date: Sat, 14 May 2022 18:40:21 +0000
Message-ID: <173006.rc873061907@nixpkgs.nixlore.dev>
In-Reply-To: <173006.rc873060706@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev> <173006.rc873060706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006#discussion_r873061907
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flakes.nix b/lib/flakes.nix
> @@ -19,4 +22,81 @@ rec {
> [...]
> +  /*
> +    Returns the structure used by `nix app`
> +
> +    Example:
> +      mkApp libnotify "notify-send"
> +      => { type = "app"; program = "/nix/store/.../bin/notify-send"; }
> +  */
> +  mkApp' = drv: binName: {

I don't think it's possible to do it that way? The best I can think of in terms of merging is to swap arguments and check if the first argument is a derivation or a string, if its a string - return a function that accepts derivation
