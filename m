From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Sat, 08 Apr 2023 23:17:38 +0000
Message-ID: <225051.rc1161168742@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1161168742
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -309,18 +370,24 @@ let
> [...]
>      meta = {
>        # Add default meta information
>        platforms = go.meta.platforms or lib.platforms.all;
> -    } // meta;
> -  });
> -in
> -lib.warnIf (buildFlags != "" || buildFlagsArray != "")
> -  "Use the `ldflags` and/or `tags` attributes instead of `buildFlags`/`buildFlagsArray`"

This shouldn't be removed either.
