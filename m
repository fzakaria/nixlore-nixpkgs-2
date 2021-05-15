From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] hylafaxplus & nixos/hylafax: small improvements
Date: Sat, 15 May 2021 10:20:17 +0000
Message-ID: <123084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123084
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I prepared this branch due to hylafax failing with libtiff 4.2.  However, I missed to open an issue early and got outpaced by #122650 -- sorry.  Yet, in the course of fixing the build, I also used the opportunity to prepare a couple of minor improvements in the hylafaxplus package and the hylafax module, which I don't want to waive.  The commits' title lines should give a proper summary of the changes.
Besides this, the pull request replaces the patch file for libtiff 4.2 compatibility from #122650 with a patch provided by Gentoo (following the suggestions in https://nixos.org/manual/nixpkgs/stable/#sec-patches).

Notifying libtiff patch contributor @ajs124 (#122650) and potential user @RamKromberg (#19392): maybe you can test and leave a review, if you can spare the time.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS: only x86-64
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`): only those needed to send/receive faxes
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

More:

- [x] sent and received faxes with analog fax modem
- [x] sent and received faxes with asterisk/iaxmodem
- [ ] other hylafax communication like SSL Fax or paging

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123084
base-commit: 83d907fd760d9ee4f49b4b7e4b1c6682f137b573
