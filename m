From: "logan12358" <logan12358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: fix checkout_ref() for "dumb http" repositories
Date: Sun, 14 Mar 2021 07:17:35 +0000
Message-ID: <116289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116289
X-GitHub-Login: logan12358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `checkout_ref()` function was written against Git 1.6.5, just before "smart http" repositories were implemented in Git 1.6.6. In 1.6.5, the `--depth` parameter is ignored when fetching from a dumb http repository. From 1.6.6, this scenario causes a failure. This change updates the comment and falls back to fetching without `--depth`.

###### Motivation for this change

This change causes `checkout_ref` to succeed in cases where I believe it is intended. I think that previously fetches from a dumb http repository would usually succeed through the `checkout_hash` fallback. As of #104714 `checkout_hash` doesn't seem to support tags (perhaps this should be changed as well?), so now `nix-prefetch-git` noticeably fails for tag revs on dumb http repositories.

I'm not 100% convinced about the chained `||`, but I can't find a way to instruct Git to "attempt" `--depth=1` or find a way to robustly fall back only if the first fetch fails due to a "dumb http" repository.

This seems to resolve #115145.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/116289
base-commit: eecacdf3d8d58ccc689b7194d33a5ba53a7bdd79
