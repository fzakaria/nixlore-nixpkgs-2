From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cider: unable to start with --ozone-platform=wayland
Date: Sat, 22 Jul 2023 06:53:25 +0000
Message-ID: <204488.c1646509907@nixpkgs.nixlore.dev>
In-Reply-To: <204488@nixpkgs.nixlore.dev>
References: <204488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204488#issuecomment-1646509907
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to navigate upstream's diff between 1.5.7 and 1.5.8 was unnecessarily difficult:

* Upstream archived that repo and renamed it to https://github.com/ciderapp/Cider
* Upstream doesn't have a changelog
* Upstream flipflops on version numbers in their `package.json` (i.e. `1.5.7` -> `1.5.8` -> `1.5.7` again) so I'm not even sure which `1.5.7` commit is the real one
* Upstream most commonly writes nonsensical commit messages, at least in the range that I suspect are the real `1.5.6` to the real `1.5.7`: https://github.com/ciderapp/Cider/compare/ee4892ce1267f61cf8d3b4ac9bc6b67e907ed107...861845b22652c01e5342f3a31444bb5f77b3b554
* But at least they happened to write something barely descriptive enough that I was able to find out that `1.5.8` is *probably* using Electron 19, for whatever that's worth, because...

Currently nixpkgs (both 23.05 and unstable) has Cider 1.6.1 packaged, [which looks to be using Electron 24](https://github.com/ciderapp/Cider/blob/9dc14bfed90876f6e5a6e6196f931e16b1dcf3f8/package.json#L113). Downgrading to Electron 24 is actually one of the fixes for element-desktop (see https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1618662374), so I think this should be working now, and in my extremely brief testing on i915, it indeed works. I'd be tempted to close this as fixed because of that, *but* [Cider 1.6.2 upgraded to Electron 25](https://github.com/ciderapp/Cider/blob/58a2eefcda991772020b86c400ee52bc670e6364/package.json#L114), which would likely reintroduce the problem, leading to this exact issue again.

 I think the root cause of this is going to be the same as the root cause of:

* https://github.com/NixOS/nixpkgs/issues/237978
* https://github.com/NixOS/nixpkgs/issues/238416
* https://github.com/NixOS/nixpkgs/issues/159267

As empirically discovered in https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1646373750, once Cider 1.6.2 lands in nixpkgs, your best bet is probably to run the program like this (replacing `program` with the actual name of the executable in `$PATH`):

```
env -u NIXOS_OZONE_WL program --use-gl=desktop
```

But also, this particular program seems to be packaged using appimage stuff which I have no knowledge of, so that may or may not further complicate things.
