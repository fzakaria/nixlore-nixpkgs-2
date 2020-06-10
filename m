From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linux: make sure all config options have the same value
Date: Wed, 10 Jun 2020 15:49:49 +0000
Message-ID: <90065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90065
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, kernel config options whose value is `yes` always override
options whose value is `no`.

This is not always desired.

Generally speaking, if someone defines an option to have the value
`no`, presumably they are disabling the option for a reason, so it's
not always OK to silently enable it due to another, probably unrelated
reason.

For example, a user may want to reduce the kernel attack surface and
therefore may want to disable features that are being enabled in
`common-config.nix`.

In fact, `common-config.nix` was already silently enabling options that
were intended to be disabled in `hardened/config.nix` for security
reasons, such as `INET_DIAG`.

By eliminating the custom merge function, these config options will
now use the default module option merge functions which make sure
that all options with the highest priority have the same value.

A user that wishes to override an option defined in `common-config.nix`
can currently use `mkForce` or `mkOverride` to do so, e.g.:
```
BINFMT_MISC = mkForce (option no);
```
That said, this is not going to be necessary in the future, because
the plan is for kernel config options defined in nixpkgs to use a
lower priority by default, like it currently happens for other module
options.

I've also added a commit that (along with #90057, which fixes other unrelated problems) fixes the hardened kernel builds due to said conflicting definitions.

Note: this came about due to https://github.com/NixOS/nixpkgs/pull/88946#issuecomment-635959637 and the following comments.
I know @teto expressed his opinion that the current merge strategy is fine as long as it's documented, but I disagree for the above reasons, and would like to discuss this issue on its own.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I've tested building the following kernels:
- [x] linux_4_4
- [x] linux_4_14
- [x] linux_4_19
- [x] linux_5_4
- [x] linux_5_6
- [x] linux_5_7
- [x] linux_hardened
- [x] linux_latest_hardened

cc @teto @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90065
base-commit: f39798eb72999d7533032bf1b478ed3db845b1d7
