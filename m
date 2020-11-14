From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Separate AdobeBlank-Regular.ttf from google-fonts package, moved to google-fonts.adobeBlank
Date: Sat, 14 Nov 2020 07:35:21 +0000
Message-ID: <103779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103779
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	modified:   default.nix

###### Motivation for this change

This absurdly large font causes `libfontconfig` to get trapped processing for hours. It managed to break my `emacs` and `thunderbird` packages. ( `emacs` did manage to respond after 40+ hours of me leaving it to run, `thunderbird` died immediately at startup ).

Frankly I don't know what Adobe was aiming to do with this font, but it has over 550,000 symbols, which is enough to murder `fontconfig`. Some ["ancient wisdom"](https://xkcd.com/979/) left in a log from a Google dev back in 2014 was helpful, as well as some discussions about a related issue with `fontconfig` #101813 and #73795

I tested the build by itself, as well as across my usual NixOS system.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103779
base-commit: 5e76b77ff60a7b5acf8f3ac9468ab4884a6113d1
