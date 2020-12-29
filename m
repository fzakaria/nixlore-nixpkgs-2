From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] microplane: init at 0.0.25
Date: Tue, 29 Dec 2020 03:47:24 +0000
Message-ID: <107861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107861
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Wanted to add `microplane` since I'm looking in to using it.

Some notes:

Using buildGoPackage instead of buildGoModile, as this project uses dep, so it looks like I need `goDeps` that buildGoPackage provides.

Using `subPackages = ["."];` because I noticed a binary named `demo` was being built, and I just wanted the `microplane` binary.

I'm renaming the binary to `mp` because that's [how the Makefile has it](https://github.com/Clever/microplane/blob/master/Makefile#L23). And I had trouble giving `-o $out/bin/mp` as a Go build flag, since it would complain that the directory didn't exist, so I just opted to rename it afterwards.

There doesn't seem to be a `-v` flag or `version` subcommand :confused: , so I'm not sure how to confirm that the version is correct.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107861
base-commit: 30ec6cf329bc18c10942e814390fbdfebc645c4b
