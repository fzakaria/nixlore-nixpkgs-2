From: "augu5te" <augu5te@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add OverlayFs Multiple lower layers support
Date: Mon, 05 Apr 2021 09:30:58 +0000
Message-ID: <118573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118573
X-GitHub-Login: augu5te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
OverlayFs  Multiple lower layers is incorrectly addressed by the prefixing (add /mnt-root) step in stage-1-init.sh:

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

OverlayFs  Multiple lower layers is incorrectly addressed by the prefixing (add /mnt-root) step in stage-1-init.sh:

Example:
`optionsFiltered=lowerdir=/mnt1:/mnt2,upperdir=/mnt3,workdir=/mnt4`

Actual prefix command (in nixos/modules/system/boot/stage-1-init.sh:):
`echo "$optionsFiltered" | sed -E 's#\<(lowerdir|upperdir|workdir)=#\1=/mnt-root#g'`

Obtained WRONG prefix:
`lowerdir=/mnt-root/mnt1:/mnt2:/mnt3,upperdir=/mnt-root/mnt3,workdir=/mnt-root/mnt4`

Proposed prefix command:
`echo "$optionsFiltered" | sed -E 's#\<(lowerdir|upperdir|workdir)=#\1=/mnt-root#g; s#:#:/mnt-root#g'`

Correct and EXPECTED prefix
`lowerdir=/mnt-root/mnt1:/mnt-root/mnt2:/mnt-root/mnt3,upperdir=/mnt-root/mnt3,workdir=/mnt-root/mnt4`

Added `if [ "$fsType" = overlay ]` to guard this prefixing step

@FRidh I'll apprecitate your opinion/review

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118573
base-commit: 7a772a476dc85ccadc05b1169569deef8c5639c2
