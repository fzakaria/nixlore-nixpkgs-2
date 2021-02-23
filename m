From: "alwinber" <alwinber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] io: 2015.11.11 -> 2017.09.06
Date: Tue, 23 Feb 2021 20:36:12 +0000
Message-ID: <114168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114168
X-GitHub-Login: alwinber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The package had three distinct problems:
- It did not build since glibc 2.32 dropped sys/sysctl.h. Luckily it ~~is only needed with Cygwin anyways~~ seems to be of little importance, see https://github.com/IoLanguage/io/issues/433#issuecomment-727950520
- The dynamically linked version of the interpreter tried to link to libm.so and segfaulted. I did not figure out the reason but instead statically linked the libraries themselves. The resulting difference in package size is 2.3M -> 3.0M.
- The version was not the latest stable release

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- io

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114168
base-commit: 6c5b1e4c7d4fa7db7a97d37dc806df15839597b8
