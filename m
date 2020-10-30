From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] [20.09] Backport AMI Boot Time and Disk Improvements
Date: Fri, 30 Oct 2020 20:21:38 +0000
Message-ID: <102182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102182
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backport:

- https://github.com/NixOS/nixpkgs/pull/102171 - stage-1: modprobe ext{2,3,4} before resizing (so resizing takes less than 45 minutes)
- https://github.com/NixOS/nixpkgs/pull/102172 - stage-1: add datestamps to logs
- https://github.com/NixOS/nixpkgs/pull/102173 - create-amis.sh: fixup shellcheck issues, improve error logging, and add configurable service names
- https://github.com/NixOS/nixpkgs/pull/102174 - AMI root partition table: use GPT to support >2T partitions (I'd like @samueldr and @cleverca22 to review this one if possible)
- https://github.com/NixOS/nixpkgs/pull/102175 - amazon-image: random.trust_cpu=on to cut 10s from boot

re #102176

Draft until I've tested the AMI.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/102182
base-commit: 45054ff648742f9ff7a80d6728cf8c577e3d87b6
