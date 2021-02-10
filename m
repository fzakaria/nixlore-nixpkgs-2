From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit: specify provided hash as refspec in `git fetch` invocation
Date: Wed, 10 Feb 2021 12:02:39 +0000
Message-ID: <112645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112645
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When trying to update the illum package to v0.5, I ran into an issue where fetchgit wouldn't fetch the repo properly.  Specifically, when trying to check out the submodule, fetchgit errored trying to `git checkout "$hash"` after fetching the submodule repo.

E.g. an example of manually invoking `nix-prefetch-git`:

    % /etc/nixos/nixpkgs/pkgs/build-support/fetchgit/nix-prefetch-git --fetch-submodules https://github.com/jmesmon/illum v0.5
    Initialized empty Git repository in /tmp/git-checkout-tmp-KMzfSgz5/illum/.git
    <...snip...>
    fatal: reference is not a tree: 1cebc0895d236bfc5cd6797d03e02c55c773ddf1
    Unable to checkout 1cebc0895d236bfc5cd6797d03e02c55c773ddf1 from https://github.com/jmesmon/ccan.

However, it works just fine to clone with a regular `git clone --recurse-submodules`, so it seems the behaviour here diverges from the `git clone` logic.  I'm guessing what's happening here is that the requested object isn't part of the history of any of the default-fetched branches, and therefore isn't part of what's fetched with a plain `git fetch`.  The changes in this PR specifically fetches `"$hash"` instead, and with these changes the `fetchgit` invocation works just fine as expected.

The thing I'm not certain of here is if the deviation from ẁhat `git clone --recurse-submodules` does is intentional or not... if the deviation is intentional and the issue is with the repo in question somehow, we should probably make sure to document the difference to a plain `git clone`.

###### Things done
Updated `nix-prefetch-git` to specifically fetch the object described by the given hash, when a hash is provided.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112645
base-commit: 17c6edb8da51d11cc75a057c0504185d486e5243
