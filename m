From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mailutils: fix compilation on Darwin
Date: Sat, 06 Feb 2021 18:31:39 +0000
Message-ID: <112180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112180
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR removes the weird explicit assignment to `NIX_CFLAGS_COMPILE`. First, this seems to be unnecessary on Linux. The package builds fine without this line and the result appears to be identical.

Second, removing `NIX_CFLAGS_COMPILE` fixes compilation on Darwin. Explanation: The `-L…` option is unneeded at compile time and consequently, `clang` outputs a warning that there were unused compiler flags. This additional warning output confuses `configure` and causes it to fail. This `configure` error is similar to #109903 and is resolved by this PR.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Paging maintainers: @orivej @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112180
base-commit: f11c4708da19f1ce7af7d4a55fc6b5db81c7e958
