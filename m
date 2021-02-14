From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] racket: 7.9 -> 8.0
Date: Sun, 14 Feb 2021 16:48:08 +0000
Message-ID: <113128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113128
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

Note: The wrapped binary `mzscheme` does not work (aborts with a core dump): It tries to read a certain portion of `$0`, but this fails because `$0` points to the much shorter wrapper script instead of the larger true binary (and even if the wrapper script would be longer, the bytes it would read from the wrapper script would probably not be what mzscheme is expecting). **This problem is not a regression, but occurs also with the current nixpkgs version of racket.** A solution is to change `exec -a "$0"` in the wrapper script to `exec "$0"`. Does anyone know how to do this in a non-hacky way? The binaries `racket` and `drracket` work just fine.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113128
base-commit: 9ca975fa8b9ce2b01be2c55a8655efc7bf1fd92c
