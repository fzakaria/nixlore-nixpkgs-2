From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grapejuice: 7.8.3 -> 7.14.4
Date: Sat, 19 Aug 2023 17:51:47 +0000
Message-ID: <250064.rc1299234889@nixpkgs.nixlore.dev>
In-Reply-To: <250064.patch.b33de2708f7e@nixpkgs.nixlore.dev>
References: <250064@nixpkgs.nixlore.dev> <250064.patch.b33de2708f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250064#discussion_r1299234889
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
> @@ -86,6 +86,16 @@ python3Packages.buildPythonApplication rec  {
> [...]
> +   substituteInPlace setup.py \
> +      --replace 'install_requires=install_requires(),' 'install_requires=install_requires(),
> +        entry_points={
> +            "console_scripts": [
> +                "grapejuice=grapejuice.cli.main:easy_install_main",
> +                "grapejuice-gui=grapejuice.cli.gui:easy_install_main"
> +            ]
> +        },'

AUR is doing `python3 -m grapejuice_packaging linux_package`
https://gitlab.com/brinkervii/grapejuice/-/blob/master/src/grapejuice_packaging/builders/linux_package_builder.py

Let's add a link to the file above the version to tell the updater to check that file for new `@build.task`'s which aren't in postInstall yet.
