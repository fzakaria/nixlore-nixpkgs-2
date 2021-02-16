From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Tue, 16 Feb 2021 09:06:04 +0000
Message-ID: <113280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a bit out of the blue but I've added my motivation for it under the appropriate heading. It was a fairly spontaneous thing that came up when I was migrating from controlling VSC extensions with VSC to Nix.

###### Motivation for this change

The current `update_installed_exts.sh` script does several things. It tries to find the Visual Studio Code (VSC) binary (although it misses `-insiders`), and then it lists the extensions and prints a Nix object for each extensions which contains the updated version and sha. The idea is that it makes it easy to migrate to having extensions controlled with Nix.

Unfortunately this makes it hard to reuse the functionality in that script in other settings. What if I just want to update a single extension?

I thought it would be nice to just separate the two concerns. As such I've created two separate scripts which are used in the  `update_installed_exts.sh` script, so that it's 100% backwards compatible. The new `update_exts.sh` script makes it easier to e.g., pipe the name of an extension to it.
```
# Examples:
#
# $ echo 'ms-toolsai.jupyter' | ./update_exts.sh
#   {
#     name = "jupyter";
#     publisher = "ms-toolsai";
#     version = "2020.12.414227025";
#     sha256 = "1zv5p37qsmp2ycdaizb987b3jw45604vakasrggqk36wkhb4bn1v";
#   }
#
# $ ./list_installed_exts.sh | ./update_exts.sh
# ...lots of output as shown above
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113280
base-commit: d8e73279b9e9dda14ba18d03f69c3747ae52a8b7
