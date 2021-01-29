From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify: use default libgcrypt / libpng
Date: Fri, 29 Jan 2021 23:58:29 +0000
Message-ID: <111227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111227
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of overriding `libgcrypt` with the (insecure) `libgcrypt_1_5` and `libpng` with `libpng12`, use the defaults for those two packages.

`spotify` was changed to use `libgcrypt_1_5` instead of `libgcrypt` in commit 165cb05ea5f42866a5b38521a8266f10045d48b2 by @monocell in PR #8157 to address #8156, which found that:

> the current spotify client seems to depend on `libgcrypt.so.11`. Pretending with libgcrypt.so.20 produces an error like:
> ```
> ... libgcrypt.so.11: version `GCRYPT_1.2' not found ...
> ```

Given that the relevant Spotify client is more than 5 years old, I don't think we have to worry about this any more. :)

Built and checked on my NixOS desktop machine because @dotlambda said he wouldn't check proprietary software in #111215.

This commit helps #106203, but doesn't close it because `libgcrypt_1_5` is still used in `staruml`.

###### Motivation for this change

`libgcrypt_1_5` has a heap overflow vulnerability; removing it is blocked on removing it from `spotify` and `staruml`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] ~~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111227
base-commit: 2b66bbd84570fcccfae4bbce0fd101c723bb92a0
