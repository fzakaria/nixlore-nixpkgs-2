From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] firefox: add ltoSupport and enable it by default
Date: Wed, 07 Oct 2020 04:11:37 +0000
Message-ID: <99922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99922
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build Firefox with LTO support as upstream does. This change switches the compiler to clang and linker to lld.

The closure size increased by ~1% (586.6M -> 592.9M).

The resulting directory of interest did decrease in size (181M -> 179M).
```
# Non-LTO build
$ du -sh /nix/store/q4295z228mic5c062ha6v6dyzjnf78vd-firefox-unwrapped-81.0/lib/firefox
181M    /nix/store/q4295z228mic5c062ha6v6dyzjnf78vd-firefox-unwrapped-81.0/lib/firefox

# LTO build
$ du -sh /nix/store/7qi4yl0f44zxd3lmka6yba0f2wdxa4nd-firefox-unwrapped-81.0/lib/firefox
179M    /nix/store/7qi4yl0f44zxd3lmka6yba0f2wdxa4nd-firefox-unwrapped-81.0/lib/firefox
```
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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99922
base-commit: 301d04f3294a80a88039a55b6f6be719f0fb7edc
