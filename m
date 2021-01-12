From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Tue, 12 Jan 2021 18:05:08 +0000
Message-ID: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

EME is enabled by default, so adding --enable-eme=widevine is a noop. This means that firefox was always being built with DRM support, even with drmSupport set to false.

I’ve been sitting on this commit for two years, because I’m not sure what the right thing to do about this now.  In the years it’s been broken, people have probably come to expect the Firefox in Nixpkgs to have DRM enabled by default.  Especially since AIUI Firefox still prompts the user to agree before downloading the Widevine blob on Linux.

On the other hand, there’s this comment:

https://github.com/alyssais/nixpkgs/blob/464dee9a9beb22f651c1ddb95fd32ab38870c304/pkgs/applications/networking/browsers/firefox/common.nix#L35

This commit currently errs on the side of following the intended functionality of the code by disabling DRM at compile time, even though that’s not the result it’s actually produced (at least for a long time).

Whichever of those two options we pick, the status quo is clearly not right, because we have a drmSupport option that doesn’t actually do anything.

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109133
base-commit: a8d2393df458f4ad71fb8bf1c4ffd8acddb2ed03
