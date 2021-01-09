From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hplip: fix hp-setup crash by adding proper NixOS PPD search path
Date: Sat, 09 Jan 2021 05:40:08 +0000
Message-ID: <108830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108830
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is to address the crash I hit recently trying to use `hp-setup`, details here: https://github.com/NixOS/nixpkgs/issues/21796.

From the commit description:

> HPLIP's getSystemPPDs() function relies on searching for PPDs below common FHS
> paths.  None of these exist on NixOS, but the code assumes that at least one of
> the directories will be found, and crashes when it doesn't (cups_ppd_path is
> None and the code passes that to os.path.join).
>
> A usable PPD search path for the running system on NixOS is
> /var/lib/cups/path/share, so this patches the source to check this path as well.
> This should fix the NixOS case and keep non-NixOS cases working too.

**Disclaimer here,** this fixes my problem with 20.09 and I've built my system config against master, but I haven't run a machine with master to actually test this out there.  I plan to do so on a spare machine when I get time to set one up, but I'm opening this now to get some eyes on it.

I'm interested in having this backported to 20.09, if it's considered safe enough.

Thanks!

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - `nixos/tests/printing.nix` passes with these changes applied to master.
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  - Well it said no packages were found.  I have done a full build of my own system config though, which includes `hplipWithPlugin`.
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
  - Not all, but I tested `hp-setup`.
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - +24 bytes.
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108830
base-commit: db1dd04c9f49d6cfb1d22977a9b8f88e72e3e41d
