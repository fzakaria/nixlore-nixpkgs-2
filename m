From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: remove as unmaintained upstream
Date: Mon, 11 Sep 2023 17:43:52 +0000
Message-ID: <253683.c1714322339@nixpkgs.nixlore.dev>
In-Reply-To: <253683@nixpkgs.nixlore.dev>
References: <253683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253683#issuecomment-1714322339
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > maintained by a different group of people.
> 
> For the record, Mélanie Chauvel maintained `exa` for years and has been active in `exa` since 2018, and she is also a maintainer on `eza`.

Okay, that's reasonable.

> But we might provide some feature flag that creates a symlink or something like it, and I'll make sure to add it to `eza` in [nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/eza/default.nix#L49) on the following release as a `lib.optional`

We can definitely do that, probably just in `installPhase`. An override-able parameter `exaAlias` could be fine, as we already have `{vi,vim}Alias` for `neovim` [here](https://github.com/NixOS/nixpkgs/blob/9699c0636d4beda82205295465a89bf831c8813e/pkgs/applications/editors/neovim/wrapper.nix#L98). Since `exa` is already removed, having a `true` default seems fine to me.
