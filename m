From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Sun, 08 Nov 2020 19:51:32 +0000
Message-ID: <103160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Packages the [JPEG XL](https://jpeg.org/jpegxl/)  reference implementation: [`jpeg-xl`](https://jpeg.org/jpegxl/).

I start this as a **draft PR** because:

* [x] need to fix that their git submodule setup is currently broken (https://gitlab.com/wg1/jpeg-xl/-/issues/57), so `src` is from my fork.
* [ ] I'm not sure I want to be maintainer for it, would be nice if somebody else would step up.

Also I'm PRing it against 20.09 to make it easy to test, of course it'll have to be rebased against `master` for the final PR.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103160
base-commit: 6d4f69155ba257facfd4ee9e5ddb6e9e52b15c56
