From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 08:12:48 +0000
Message-ID: <226218.rc1167433115@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167433115
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,82 @@
> [...]
> +# when we set `configureFlags`.
> +, extraEnableFlags ? {
> +  /* The format is as follows:
> +  dnd = true;
> +  iiimf = false;
> +  scim = false;
> +  */
> +}

Neat feature but many flags probably need extra deps aswell and at that point you're in overrideAttrs territory anyways.

I like this pattern though as, contrary to list args, set args can work well with overrides because sets can be updated and attrs thereby overridden. I.e. `mlterm.override (old: { extraEnableFlags = old.extraEnableFlags // { foo = false, bar = true; }; })`

Could also be a good alternative to your feature lists.
