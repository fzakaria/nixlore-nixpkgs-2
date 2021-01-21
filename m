From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 21 Jan 2021 22:07:31 +0000
Message-ID: <100655.c764972160@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-764972160
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the test I mentioned (it took much longer to build than I expected), corrected a few problems and organized the commits. I think now I can finally show what I've been doing.

## Respositories

- [steam-runtime-tools](https://gitlab.com/luigipiucco/steam-runtime-tools);
- [SteamLinuxRuntime](https://gitlab.com/luigipiucco/steamlinuxruntime);
- [nixpkgs](https://github.com/LuigiPiucco/nixpkgs);

### steam-runtime-tools

Relevant branches are `nixos` and `nixos-buildable`. The first is what I propose to merge with upstream, the second just contains a nix expression for easy building of pressure-vessel with my changes applied while they don't reach distribution, if anyone want's to try it out.

### SteamLinuxRuntime

Relevant branch is `ld-preload-nixos`. It fixed the `libstdc++` issue due to `LD_PRELOAD`, but I removed the `PRESSURE_VESSEL_*` variables, since the idea now seems to be ignoring them for a custom sysroot.

### nixpkgs

Relevant branch is `steamrt`. It adds a package, steamrt, that is the sysroot I mentioned. Also adds some functionality to buildEnv that was needed to properly build the sysroot. To activate it with the proper drivers, use  `programs.steam.enable = true` in the config. Just adding steam to the system won't add proprietary drivers.

## Comments

> I'm curious how you got it to run outside the bwrap

I'm unsure whether its doing that or not. Initial testing, about 2 weeks ago, indicated it did, and that's why I said so here. But now I'm more leaning toward thinking it is, in fact, inside Steam's bwrap, but that just that isn't enough.

> If the environment block passed to `SrtGraphics` is empty, then `SrtGraphics` will fall back to what it expects the default search path to be in the absence of environment variables

I more-or-less implemented this; instead of passing an empty environment, I removed the loader and XDG variables. Now, none of them need to be set prior to launching Steam (nor will they be considered if they are set), they will always fallback when the provider is not `/`.

> I'm hoping that we can end up with a solution where pressure-vessel-wrap uses precisely the graphics stack from the bwrap environment in which Steam is run

I also think this would be good. Currently, I think in terms of library versions this is true, but there's still the added complexity of the sysroot.
