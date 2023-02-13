From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Mon, 13 Feb 2023 13:09:55 +0000
Message-ID: <209099.rc1104450634@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1099026923@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1099026923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1104450634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -190,6 +193,80 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      # Tracks the list index in the fold accumulator
> +      (foldl' (i: path:
> +        if isValid path
> +        then i + 1
> +        else throw ''
> +          lib.path.subpath.join: Element at index ${toString i} is not a valid subpath string:
> +              ${subpathInvalidReason path}''
> +      ) 0 subpaths);

Good point, using an `if` now.

Regarding assertions in general, yeah maybe `assert` is being abused in that way in Nix, just because it's somewhat easier to type. For now it seems to be the pattern though, so I still think that with https://github.com/NixOS/nixpkgs/pull/215166 it's okay to replace this `if` here with an `assert assertAll isValid subpaths`
