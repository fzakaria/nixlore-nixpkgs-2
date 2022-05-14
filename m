From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add exec, eachSystem, mkApp functions
Date: Sat, 14 May 2022 18:43:24 +0000
Message-ID: <173006.rc873062237@nixpkgs.nixlore.dev>
In-Reply-To: <173006.rc873060706@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev> <173006.rc873060706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006#discussion_r873062237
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

Actually, another thought occurred - one argument that accepts either attribute set (same as flake-utils) or derivation. This would be a pretty clean implementation.

Anyways, let's wait and see what supreme codeowners has to say about all this, not sure what are your thoughts on the matter but I think its time for reviewers to give in and merge this or something similar
