From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_fwupd:_1.4.6_=E2=86=92_1.5.1?=
Date: Tue, 27 Oct 2020 07:46:40 +0000
Message-ID: <101826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101826
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://blogs.gnome.org/hughsie/2020/10/26/new-fwupd-1-5-0-release/
https://github.com/fwupd/fwupd/releases/tag/1.5.0

* [x] The changelog mentions removed dependency on efivar but we still need the package because it also contains efiboot required dependency. https://github.com/fwupd/fwupd/pull/2485
* [x] Blacklist options were renamed.
* [x] Test firmware was moved to a separate repo. We need to install it or some tests will be skipped. https://github.com/fwupd/fwupd/pull/2330
* [x] Initially, there was an option to configure dbx but in the end, it was removed in favour of bespoke dbxtool. https://github.com/fwupd/fwupd/pull/2061, https://github.com/fwupd/fwupd/pull/2318, https://github.com/fwupd/fwupd/pull/2329
* [x] Fwupd now checks hashes of plug-ins and will complain loudly that it is tainted. – This is caused by loading the `invalid` plug-in since we remove it from blacklist in installed tests.
* [x] Installed tests complain about not being able to access cdn, even though we are not setting CI_NETWORK env var. [Reported](https://github.com/fwupd/fwupd/issues/2566).
* [x] g_strcontains assertion, opened [issue](https://github.com/fwupd/fwupd/issues/2564) and [pr](https://github.com/fwupd/fwupd/pull/2565)
* [ ] `cc1: warning: /nix/store/jk52cw6djmyc4k1dqz38hagpkn75d6fx-tpm2-tss-3.0.1/include/tss: No such file or directory [-Wmissing-include-dirs]`
     seems to not matter, will be fixed by next release https://github.com/tpm2-software/tpm2-tss/commit/26663f03ee64cf3108db5f87f8c4defe8a792c42

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101826
base-commit: 30b932e46b13a9ad6640c0429c97c2af20458228
