From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] callCabal2nix: detect invalid names and print a good error
Date: Sun, 11 Apr 2021 11:01:09 +0000
Message-ID: <119123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119123
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A friend used an invalid haskell package name, which resulted in a very
bad error message from callCabal2nix, on account of them calling
`cabal init` from their project directory, `bad_name`, which generated a
`bad-name.cabal` file. They didn't notice and did something like
`callCabal2nix "bad_name" ./. {};` in their overlay, generating an
*atrocious* error message on the file not existing:
```
building '/nix/store/00000000000000000000000000000000-cabal2nix-bad_name.drv'...
installing
cabal2nix: nix-prefetch-url: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
builder for '/nix/store/00000000000000000000000000000000-cabal2nix-bad_name.drv' failed with exit code 1
error: build of '/nix/store/00000000000000000000000000000000-cabal2nix-bad_name.drv' failed
```
We can and should detect this and throw an assertion explaining what
went wrong on our side.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/119123
base-commit: 9e9527b1b4bc632f89039be243fdd285a153cb21
