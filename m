From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 21 Dec 2020 22:56:04 +0000
Message-ID: <100655.c749242610@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-749242610
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all under the assumption that runtimes need to be patched for nix, which they might if they are only used during game runtime:

If all games will eventually use pressure vessel, we could eventually stop doing our own bwrapped steam, and just "nixify" (e.g. patchelf) steam + runtimes to work on NixOS. 

Providing a usable and consistent base for game vendors to use is difficult on Linux, and I don't there's a community more familiar with the pains of packaging software than NixOS (or other non-FHS compliant distros).

I guess my ask is, allow some way for users to prevent binaries being pulled down at runtime. Trying to do "something for the user at runtime" is often detrimental to most nix workflows. Pre-compiled binaries don't work without some bwrapped/chroot'ed environment (or using something like `patchelf` to edit , and script may call a command that doesn't exist. Essentially we have to add "impurities", for it work, and then pressure_vessel is trying to remove the impurities.

I would much rather package the various `scout`, `soldier`, `sniper`, `medic`, `pyro`, ... runtimes and tell steam where to find it:
```
# pressure_vessel.toml
[runtimes]
scout = /nix/store/....-steamrt-scout-0.20201203.1
soldier = /nix/store/....-steamrt-soldier-...
sniper = /nix/store/....-steamrt-sniper-...
...

[options]
fail_on_missing_runtime = true
```

and then in nix, we can just call steam through a wrapper:
```
# steam
export PRESSURE_VESSEL_CONF=${PRESSURE_VESSEL_CONF:-/nix/store/...-pressure_vessel.toml}
exec /nix/store/...-steam/bin/steam-unwrapped "$@"
```
