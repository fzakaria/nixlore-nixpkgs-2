From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jellyfin-mpv-shim: 1.5.11 -> 1.7.1
Date: Tue, 04 Aug 2020 11:00:23 +0000
Message-ID: <94654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94654
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New Upstream release https://github.com/iwalton3/jellyfin-mpv-shim/releases/tag/v1.7.1. Also updated jellyfin-apiclient-python to the latest required release.

----

This release supports enabling some prepackaged MPV shaders via the configuration menu (https://github.com/iwalton3/default-shader-pack).
The shader pack combines 5 shaders with different licenses (LGPL3+, MIT, Unlicense). Packaging these shaders increases the closure size by ~2.6MB.

**Question:** Is there a better way to embed the shader repository?

----

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/7hj9aj8gghpx5nbrd1krgfbk7wj2xd5j-python3.8-jellyfin-apiclient-python-1.5.1	  119736832
/nix/store/rvpppa3qkyl1f0cs2xkfrkilyqhp9g7p-python3.8-jellyfin-apiclient-python-1.6.1	  119757208

/nix/store/lgmaqqmx0dk0djmil1j6mzvff2drl2yz-jellyfin-mpv-shim-1.5.11	  366087568
/nix/store/nby703qvd8yxjxxbhli92qxbagzks4fa-jellyfin-mpv-shim-1.7.1	  368883280
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94654
base-commit: 01cf3b41aa975111db09fb54dab0a8e57b95502a
