From: "TheNexusAvenger" <TheNexusAvenger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grapejuice: 7.8.3 -> 7.14.4
Date: Sat, 19 Aug 2023 18:31:25 +0000
Message-ID: <250064.rc1299238571@nixpkgs.nixlore.dev>
In-Reply-To: <250064.rc1299234889@nixpkgs.nixlore.dev>
References: <250064@nixpkgs.nixlore.dev> <250064.rc1299234889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250064#discussion_r1299238571
X-GitHub-Login: TheNexusAvenger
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

Above which version? Line 90 (specifies a version a section was removed), line 22 (package version), or somewhere else? Any additional wording besides putting a link?
