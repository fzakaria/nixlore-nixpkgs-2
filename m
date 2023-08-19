From: "TheNexusAvenger" <TheNexusAvenger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grapejuice: 7.8.3 -> 7.14.4
Date: Sat, 19 Aug 2023 19:24:00 +0000
Message-ID: <250064.rc1299243233@nixpkgs.nixlore.dev>
In-Reply-To: <250064.rc1299234889@nixpkgs.nixlore.dev>
References: <250064@nixpkgs.nixlore.dev> <250064.rc1299234889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250064#discussion_r1299243233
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

Thanks. I didn't move to it because I couldn't figure out how to get it to work.

Sadly, there is a new problem though which I didn't run into yesterday. Opening Roblox shows "Roblox does not support Admin installation, please rerun RobloxPlayerInstaller without admin privilege". [It happens on other distributions as well](https://gitlab.com/brinkervii/grapejuice/-/issues/494), and may be a problem with Roblox itself. Regardless though, I can confirm those changes for Grapejuice work on a near-clean NixOS install.

Edit: I rolled back to my changes on the NixOS VM I have and cleared the WINE prefixes. This issue still happens then. My guess is this is on Roblox to resolve.
