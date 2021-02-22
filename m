From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Mon, 22 Feb 2021 13:14:51 +0000
Message-ID: <114000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change
Closes https://github.com/NixOS/nixpkgs/pull/84158.
In a followup I'd like to pick up or encourage @puckipedia towards https://github.com/NixOS/nixpkgs/pull/88789. LUKS+ZFS is a tentative goal to having plymouth working entirely as expected.

This pull request focuses on getting "FlickerFree Boot" with the BGRT theme, an initiative from Fedora https://fedoraproject.org/wiki/Changes/FlickerFreeBoot, that now (as usual because RedHat values) other projects can benefit from. Most recently (IIRC), Ubuntu is using the master branch of plymouth. Whether plymouth is ready for release is debated, but if you look at this pull request certain polishing upstream is needed, but if you want it we certainly can use it.

I tested this pull request on a machine with using i915 and it worked pretty well, nothing seemed weird.
Here's an actual example of how the bootsplash should look: https://ic.pics.livejournal.com/hansdegoede/13347631/433/433_900.png, with a vendor image, a logo, and spinner.

If you want to see examples in other situations the mockup is useful: https://gitlab.gnome.org/Teams/Design/os-mockups/-/blob/master/boot/boot-progress.png, but they changed the shutdown to be the same as the startup.

#### Todo's:
- [x] Need a better logo available

~We need something monochromatic, the current image we have looks too big and draws too much attention to itself.
Mentioned this in https://github.com/NixOS/nixos-artwork/pull/58.~

- [x] Switch to the white version of the nixos logo https://github.com/NixOS/nixpkgs/pull/114276
  - [x] Merge https://github.com/NixOS/nixos-artwork/pull/59 and update nixos-artwork

- [x] We need to sync the GDM logo with this logo change for a smooth transition https://github.com/NixOS/nixpkgs/pull/114387

- [ ] Testing for AMD+Nvidia users would be helpful but isn't required

- [x] logo doesn't show up at shutdown
In initrd we copy these logo's, but on the actual system we
would need to use `environment.etc`. However, when I try to do this I get `ln permission denied` errors.  It's also rather confusing that in initrd everything is in $out/share,  but on the running system it's /etc. ~This might require patching all theme files `ImageDir` to /run/current-system, and using `runCommand` to get an installable derivation with the logos?
It seems the source code attempts to change directory to the location of the image files, so no XDG_DATA_DIRS.~
Why doesn't plymouth use the logo path it's configured to use?

#### Questions:
In pull request the following nix code is added:
```nix
boot.initrd.availableKernelModules = [ "i915" ];
```
also part of the work done by Fedora to get fastboot enabled for Intel users.
This sort of thing is a part of nixos-hardware, but I think ideally nixos really should have some base profiles that `nixos-generate-hardware` detects and adds like https://github.com/NixOS/nixos-hardware/blob/0cb5491af9da8d6f16540ffc4db24e2361852e46/flake.nix#L77
Perhaps in the release note nixos-hardware can be mentioned or just the configuration for intel users if they're not already using it.

#### Thanks
@eadwu and @andersk were motivation to finally fix this

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114000
base-commit: 04ac9dcd311956d1756d77f4baf9258392ee7bdd
