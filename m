From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Sat, 14 Nov 2020 04:08:53 +0000
Message-ID: <100120.c727140821@nixpkgs.nixlore.dev>
In-Reply-To: <100120@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#issuecomment-727140821
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi all, finally had the time to pick this up again but hit a bit a dependency bump in the road.
>
> I've updated the derivation and included the systemd definitions.
> The recipe now targets cpupower-gui 1.0.0 which requires a new dependency (`libhandy`).
> In both 20.03 and 20.09 `libhandy` seems to be too old (0.13) giving:
>
> ```
> Traceback (most recent call last):
>   File "/nix/store/mw8qwbi9f0siq2r580frqbvfy40bpnsx-cpupower-gui-1.0.0/bin/.cpupower-gui-wrapped", line 368, in <module>
>     from cpupower_gui import main
>   File "/nix/store/mw8qwbi9f0siq2r580frqbvfy40bpnsx-cpupower-gui-1.0.0/share/cpupower-gui/cpupower_gui/main.py", line 38, in <module>
>     from .window import CpupowerGuiWindow
>   File "/nix/store/mw8qwbi9f0siq2r580frqbvfy40bpnsx-cpupower-gui-1.0.0/share/cpupower-gui/cpupower_gui/window.py", line 23, in <module>
>     gi.require_version("Handy", "1")
>   File "/nix/store/ffq6gk1jj2zq5xwn7yl4pvp69f0zzx9i-python3.7-pygobject-3.34.0/lib/python3.7/site-packages/gi/__init__.py", line 133, in require_version
>     (namespace, version))
> ValueError: Namespace Handy not available for version 1
> ```
>
> The master branch of nixpkgs includes a newer `libhandy` (version 1.0.0) but backporting wasn't a simple copy so I didn't pursue that direction.
> Building `cpupower-gui` and executing from master seems to work fine.
>
> Due to the extra dependency, I'm still running cpupower-gui 0.9.1 which works fine in `nixos-20.03` (my current) and _I assume_ will also in `nixos-20.09`.
>
> With that I'm thinking that it might make sense to push cpupower-gui 0.9.1 first to allow inclusion in `nixos-20.09` and push 1.0.0 in a separate PR. Thoughts?

We could just add a libhandy package to 20.09 like `libhandy_1`. And in the backport PR you can add that package, cherry-pick this, and then make another commit to make it use `libhandy_1` so it builds.
