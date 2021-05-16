From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] julia: init julia_10-bin and julia_16-bin
Date: Sun, 16 May 2021 01:46:32 +0000
Message-ID: <123188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123188
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Recent attempts to package [Julia](https://julialang.org) v1.6.x and unbreak v1.0.x have [failed and stalled](https://github.com/NixOS/nixpkgs/pull/117881). As it stands, we know that we have [test failures](https://github.com/NixOS/nixpkgs/issues/121101) and breakages for the source-based expressions in Nixpkgs. As a response to this, I adapted an older expression that uses `autoPatchelfHook` on the official binary releases and added a few patches to resolve test failures. This is what you are seeing in this PR.

Note that I am currently only supporting `x86_64-linux`, but expect me to add `i686-linux` and `aarch64-linux` as soon as I have access to hardware that will allow me to develop and test them. My strategy is to get on the [NixOS aarch64 build box](https://github.com/nix-community/aarch64-build-box/pull/109), but pointers for sensible development and testing for `i686-linux` would be welcome. If the merging of this PR drags on I will try to add support for them here, otherwise expect swift PRs to follow.

I think there are good reasons to maintain both source and binary packages for Julia given the complexity that comes with packaging it – as seen in the other issue and failures to get v1.6.x into a passable state. Furthermore, I have managed to get system image patching working, so that we could even potentially have a binary release with patches necessary to unbreak the parts of the Julia package ecosystem that is currently failing for both source and binary releases on Nix. Note that this is not in this PR as it is not necessary to get a binary release on par with our existing source-based packages.

Minor note, patches lifted from my [Julia fork](https://sr.ht/~ninjin/julia-nix) for the relevant releases. Thankfully these could be recycled from my failed attempts at source builds.

@7c6f434c, @garrison, and @rbvermaa: I am currently standing as sole maintainer for this one, but if you are up for it I am happy to add you to share the “load” as you stand as maintainers for the source-based Julia packages.

@samuela: I am still unable to develop and test on `x86_64-darwin`, so if you (or anyone else) want to (well “can”, really) maintain it I would be very thankful.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

**Edit:** Spelling and grammar.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123188
base-commit: c58b97674b12d238d9d21e8ab9ee9d7a6b81ae8f
