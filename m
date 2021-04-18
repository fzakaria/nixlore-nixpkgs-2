From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mpir: Add --enable-fat build option
Date: Sun, 18 Apr 2021 11:58:57 +0000
Message-ID: <119791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119791
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add --enable-fat to configuration options of mpir so that CPU-features of the build-machine are not relied upon in the library which may cause issues on older CPUs where these features are not present.

###### Motivation for this changeNixOS/nixpkgs/compare/master...polygon:mpir?expand=1

Programs using mpir can crash on older CPUs because newer CPU features from the build host are baked into the library due to CPU feature detection during build. This is also a major issue for reproducible builds since the outcome depends on the CPU architecture of the build machine.

In my case, using 'gqrx' failed with 'Illegal Instruction' because a SHRX instruction was not available. See the following Github issues and Reddit threads where this was discussed:

https://github.com/NixOS/nixpkgs/issues/58950
https://www.reddit.com/r/NixOS/comments/msqvb1/illegal_instruction_with_binaries_from_nix_store/

The --enable-fat option builds a combined x86_64 and x86_32 binary with runtime CPU feature detection which should alleviate these issues. On other CPU architectures, this will not change the build (according to documentation, untested)

###### Things done

I've built the binaries on a newer build-host and transferred them using `nix copy` to an old machine. Without this patch, the binaries crash on the old machine. With the patch, the binaries work on the old machine.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119791
base-commit: 8e16538785c87e081cfb5fa68847b3aa550c33c6
