From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium 111+ builds crashy under sway with output scale != 1
Date: Sat, 08 Apr 2023 10:13:04 +0000
Message-ID: <225277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225277
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Chromium (under sway wayland) crashes either at startup or when windows are moved between my two displays a few times. Reproducible with an empty profile. First appears in https://github.com/NixOS/nixpkgs/commit/de134a16be5e6393b8852b4c4aa61bc623c13eb8

I initially [reported this upstream](https://bugs.chromium.org/p/chromium/issues/detail?id=1430657), but I've been unable to reproduce running the official builds with `steam-run` (`chrome://gpu` looks about the same as with nixpkgs build) so I'm now convinced this is something particular to the nixpkgs builds.

### TODO

- [x] Try to reproduce on another wayland env like plasma
  - couldn't reproduce on `startplasma-wayland`, Hyprland, or river, trying to replicate conditions/procedure (laptop hidpi output scale 2.25, using keybind to rapidly cycle maximize or fullscreen window between outputs). Text is a little blurry with the fractional scaling on hidpi output on all those compositors, but seems crisp always on sway. maybe related? Anyway, this seems to be a __sway-only bug__.
- [x] ~~I haven't heard from anyone else with this issue. I'm on an i915 igpu laptop (gen7)~~ **update:** it seems like @yashlala has the same crash with Arch Linux builds, while primeos can't repro with similar hardware/software.
- [x] ~~I'm 95% sure this started before I enabled the xanmod kernel, but I should check that~~ reproducible with default kernel
- [x] Test with both outputs scale=1
  - `eDP-1 scale=1`: no crash :thinking: 
  - `scale=2`: crash
- [ ] Build chromiumDev and see if it's present there.
  - [x] solve tmpfs out of space first. **update:** added swap, and set tmpfs size to 100% yield 16GB space
  - Especially curious whether [1356014 - \[Linux\]\[Wayland\] Non-integer scaling support - chromium](https://bugs.chromium.org/p/chromium/issues/detail?id=1356014) makes any difference. That commit [seems to be in the current dev + beta](https://chromiumdash.appspot.com/commit/5e6a7691b5f63df3e30173f073ae8e9f697d5228). It has since been reverted but the revert [isn't in the channels yet afaict](https://chromiumdash.appspot.com/commit/446e2ae1963fe5d3ea0ffb548aad44e4182cef04). [Reland "\[Linux/Ozone/Wayland\] Support fractional-scale-v1" (4370091) · Gerrit Code Review](https://chromium-review.googlesource.com/c/chromium/src/+/4370091) is the one to watch going forward.
- [ ] Also, with above build, test with sway@HEAD which has [changes related to the fractional scaling protocol](https://github.com/search?q=repo%3Aswaywm%2Fsway+scale&type=commits&s=committer-date&o=desc)
### Notify maintainers

@primeos 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20-xanmod1, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225277
