From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] platformio: Add udev rules to package output
Date: Thu, 02 Jul 2020 09:23:31 +0000
Message-ID: <92000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92000
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The udev rules shipped with platformio are not part of the package output. This is a follow up to #91679 (I'll close the PR when this gets merged)

###### Things done
Put the udev rules into `$out/lib/udev/rules.d/99-platformio-udev.rules`. This also adds a patch to change the default warning when the rules are not found to a more NixOS specific message.

Some things feel weird for me:
1.) Is calling `fetchFromGitHub` in multiple places with the same arguments considered good style? I could not think of a better way to do this.
2.) Is patching a appropriate way to inform about the usage of the udev rules?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/92000
base-commit: ba67663b0aaa46a34a8d9eed024982a3968ce3e3
