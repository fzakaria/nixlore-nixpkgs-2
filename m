From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plasma-workspace: add glib-networking and gstreamer as dependancies (for environment variable)
Date: Fri, 23 Oct 2020 16:45:41 +0000
Message-ID: <101477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101477
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to use the radio plugin for plasma desktop. It use qtmultimediaplayer, who need gstreamer plugins and glib-networking as runtime dependancies. As I was unable to find how to make glib depend on glib-networking at compile time (cycling dependancies, althought some stuff should be doable by compiling a minimal glib-networking version in the same derivation of glib, I decended it may be a subject for another day). With this, I can play the radio I want, which use https. (I also need to load the vaapi gst plugin at runtime, via a global environment variable).

Some more info about my research to have those depencies: https://github.com/NixOS/nixpkgs/issues/72579
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) (nixos/tests/plasma5.nix)
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`) (haven't done this manually, but I switched my system to my fork, and it have no problem).
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

A question I have is: Should I add the vaapi plugin for gst here ? My audio stream also require it, but it isn't a default installation of wrapGApps, and may add unwanted use of storage.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101477
base-commit: cf068be825a4f135d0d1d17947174acb3cd079e7
