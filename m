From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pygobject: don't propagate cairo dev dependencies
Date: Thu, 31 Aug 2023 20:42:00 +0000
Message-ID: <252613.rc1312206126@nixpkgs.nixlore.dev>
In-Reply-To: <252613.patch.e0d3d074ab4e@nixpkgs.nixlore.dev>
References: <252613@nixpkgs.nixlore.dev> <252613.patch.e0d3d074ab4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252613#discussion_r1312206126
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

Are you sure this will not break stuff like pkg-config lookup? Or whatever was the reason for this propagation.
