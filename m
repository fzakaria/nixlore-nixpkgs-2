From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nextcloud: fix missing quotes arround $* in occ wrapper and replace with $@
Date: Sun, 20 Dec 2020 16:44:04 +0000
Message-ID: <107267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107267
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow this to work:
    nextcloud-occ config:app:set theming slogan --value="A place for testing"

###### Motivation for this change
`nextcloud-occ config:app:set theming slogan --value="A place for testing"` fails

![nextcloud-occ config:app:set theming slogan --value="A place for testing" gives an error](https://user-images.githubusercontent.com/662538/102718448-7227f800-42e8-11eb-8d12-658a26929d29.png)

`$*` → `config:app:set` `theming` `slogan` `--value=A` `place` `for` `testing`
`"$@"` → `config:app:set` `theming` `slogan` `--value=A place for testing`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date (no changes needed)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107267
base-commit: e3b15e2be279d20495221dc1173be2e6d74a2839
