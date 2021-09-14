From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: Allow opening .dwg files
Date: Tue, 14 Sep 2021 20:47:48 +0000
Message-ID: <137638.rc708620634@nixpkgs.nixlore.dev>
In-Reply-To: <137638.rc708462684@nixpkgs.nixlore.dev>
References: <137638@nixpkgs.nixlore.dev> <137638.rc708462684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137638#discussion_r708620634
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -56,6 +57,11 @@ mkDerivation rec {
>      hash = "sha256-XZ+fRl3CPCIFu3nHeMTLibwwFBlG/cWpKJlI58hTAuU=";
>    };
>  
> +  postPatch = ''

It is not necessary but without this, freecad is not reproducible. If one installs older or newer version of dwg2dxf, freecad may behave differently. [Nixos title page](https://nixos.org/) says: "Nix ensures that installing or upgrading one package cannot break other packages" and this is not true if this patching is removed.

An alternative way to achieving reproducibility is to add a wrapper, which prepends nix store path to dwg2dxf to PATH. I didn't know how to do it, but it seems it is documented [here](https://nixos.org/manual/nixpkgs/unstable/#qt-runtime-dependencies). It's probably cleaner than patching in absolute path, so I'll update the PR.
