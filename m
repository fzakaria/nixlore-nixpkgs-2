From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Sat, 01 Apr 2023 16:22:23 +0000
Message-ID: <222155.c1493037387@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#issuecomment-1493037387
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an aside there is an argument to be made that NixOS' `nixpkgs.nix` module should really be called `pkgs.nix` along with the option (`nixpkgs -> pkgs`).

Not sure about `pkgs.nix`, as I'd read that as the `nix` package, but in theory I'd like `pkgs`, because setting that module argument is the goal of the module.

> Perhaps, also to avoid option name clashes with NixOS, the introduced option could be called `pkgs`,

A clean slate. I see the appeal, but it might actually make the migration harder rather than easier. Realistically, we'll want to improve the individual options and take our time to do it, but I doubt that it's really worth renaming. Probably best to let the ecosystem complete a `system`+`*System` -> `{host,build}Platform` migration first.

> and assume purity, thus avoiding the cost of evaluating the impurity wrapping code on `pkgs`.

This evaluation cost is negligible, especially in comparison with all the things that have to be evaluated just to get to a `stdenv`.
