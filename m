From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.rtl8821ce: 5.5.2_34066.20200325 -> unstable-2020-12-16
Date: Fri, 11 Dec 2020 14:31:33 +0000
Message-ID: <106661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106661
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I noticed that on kernel 5.9.12 the wifi driver seems to sometimes not work correctly, which causes the system to not boot into my graphical session. Based on my minimal testing, this seems to fix that.

Tested with `linuxPackages_latest`.

Versioning was (as far as i can tell) based on [this](https://github.com/tomaspinho/rtl8821ce/blob/69765eb288a8dfad3b055b906760b53e02ab1dea/dkms-install.sh#L11). This does not increment on every commit, while we weren't fetching a specific version, but instead a git commit. I've switch to the `unstable-${date}` convention.

This fixes: #107829

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nixpkgs-review pr 106661`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106661
base-commit: 11ec29dd70d75274aa2557f3802ba91af9727508
