From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pygobject: don't propagate cairo dev dependencies
Date: Sat, 20 Jan 2024 17:27:59 +0000
Message-ID: <252613.rc1460563425@nixpkgs.nixlore.dev>
In-Reply-To: <252613.rc1312206126@nixpkgs.nixlore.dev>
References: <252613@nixpkgs.nixlore.dev> <252613.rc1312206126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252613#discussion_r1460563425
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
> @@ -42,15 +42,15 @@ buildPythonPackage rec {
> [...]
>      glib
>    ] ++ lib.optionals stdenv.isDarwin [
>      ncurses
>    ];
>  
>    propagatedBuildInputs = [
>      pycairo
> -    cairo

I think @Artturin’s suggestion to propagate `cairo` from `pycairo` is correct as well (`cairo` is in `Requires` section of `py3cairo.pc`’), in which case the `.out` hack will be needed. But that is functionally orthogonal to this change (even though it will basically revert it – but we cannot do much about it without https://github.com/NixOS/nixpkgs/pull/102613).
