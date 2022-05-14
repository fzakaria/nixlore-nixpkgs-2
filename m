From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add exec, eachSystem, mkApp functions
Date: Sat, 14 May 2022 18:27:18 +0000
Message-ID: <173006.rc873060706@nixpkgs.nixlore.dev>
In-Reply-To: <173006.patch.549198aba426@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev> <173006.patch.549198aba426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006#discussion_r873060706
X-GitHub-Login: SuperSandro2000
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

Wouldn't it be easier to combine those and fall back to the first argument of the second is not defined?
