From: "TheNexusAvenger" <TheNexusAvenger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grapejuice: 7.8.3 -> 7.14.4
Date: Sun, 20 Aug 2023 05:52:19 +0000
Message-ID: <250064.rc1299307319@nixpkgs.nixlore.dev>
In-Reply-To: <250064.rc1299234889@nixpkgs.nixlore.dev>
References: <250064@nixpkgs.nixlore.dev> <250064.rc1299234889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250064#discussion_r1299307319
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

Looking at the conversations again, the only *current* way to resolve the issue seems to be using WINE Staging 8.13, or a custom-compiled version of wine-tkg that doesn't exist yet. It has the advantage of including a patch to get Vulkan working with Roblox Studio at the cost of... well... not existing, yet.
