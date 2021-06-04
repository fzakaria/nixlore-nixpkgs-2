From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] anbox: fixes and upgrades
Date: Fri, 04 Jun 2021 02:25:51 +0000
Message-ID: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make anbox work.

Some changes, mainly geared towards making it work.

Technically some of the changes could be considered breaking... But anbox *doesn't work at all* currently. So it can't be more breaking than that.

The AArch64 image *from anbox* doesn't work on my system. Though the *postmarketOS* image works fine.

Outdated info about kernel config
Newer kernels will require this configuration to be set:
```nix
{
boot.kernelPatches = [
  {
    name = "anbox-options";
    patch = null;
    extraConfig = ''
      ASHMEM y
      ANDROID y
      ANDROID_BINDER_IPC y
      ANDROID_BINDERFS y
    '';
  }
];
}
```
I do not know if we would prefer setting these as defaults. They're not modules, so it changes the way the kernel acts I guess.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested with:

 - Pinebook Pro, kernel 5.11, with kernel configuration snippet added

###### To be done

 - [x] Test on x86_64
 - ~~Test on kernel with compatible anbox module (e.g. 5.4)~~
 - ~~Validate how it acts on 5.5+ when the kernel is configured "incorrectly"~~
 - [x] Add image edition facilities (to allow end-users to e.g. add F-Droid or a rooting solution...)
 - [x] Look at making the generated desktop files more robust ([hint](https://github.com/anbox/anbox/blob/9de4e87cdd05135e1c71e6eadb68bf82719cebdf/src/anbox/application/launcher_storage.cpp#L72-L74))
 - ~~[Adopt `linux-zen` patches](https://github.com/NixOS/nixpkgs/pull/102341#discussion_r554550133)?~~ No [they reverted them](https://github.com/NixOS/nixpkgs/pull/102341#issuecomment-792173609)
 - ~~Add "OSS" [android-tools](https://github.com/nmeum/android-tools)~~ #124992 already did it... I feel silly.
 - [x] Use those android tools for the anbox test
 - [ ] Give escape hatches for "expert mode use" through internal options; `useAnboxModules` and `useBinderFS` options that defaults according to the current semantics of looking at the kernel version. (Mobile NixOS, and devices using vendor kernels may not fit the requirements, but will actually work.)

* * *

**TO ANYONE TESTING**: Can you please include these informations:

 - Kernel package used (e.g. linuxPackages_latest)
 - How exactly you made `ashmem` and `binderfs` available

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125600
base-commit: ea8ebdb04473b0e3f68e674503f962cdd255b7e2
