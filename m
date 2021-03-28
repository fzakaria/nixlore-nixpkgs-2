From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] julia: cleanup/reorganisation
Date: Sun, 28 Mar 2021 13:04:54 +0000
Message-ID: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The Julia ecosystem needed – in my opinion – a bit of work in that expressions had large redundant chunks, v1.0.x was broken due to CVEs, etc.

###### Things done

I am not sure how the Nixpkgs community feels about very large PRs, but it was all interconnected and I have done my utmost to break everything down into small incremental commits. Comments are more than welcome and here is a high-level summary reflecting the individual commits:

* Rewrite/cleanup of the v1.0.x expression, highlights:
    * Patch to resolve libgit2 CVEs by bumping version
    * Removed large redundant chunks of the expression
    * Simplified by relying on official tar with dependency sources
    * Patch to only disable tests requiring networking
    * More comments across the board
* Dropped `julia_13` as it is not supported upstream
* Dropped `julia_1` as it was unclear if it referred to v1.0.x or v1.y.z.
* Introduced `julia-lts` and `julia-stable` to replace the “numbered” aliases as these are the only two releases that will ever be supported upstream. This saves us from deprecating multiple aliases each year and simplifies our expressions somewhat.
* Make the LTS the default branch. This reverts the non-syntax part of 1e4c335a94b2df4e74a1e447d2f7074a09ada478, but opinion is that the expected default by an end-user.
* Removed redundant patches:
    * mtime
    * diagonal test

Comments are more than welcome. I had also intended to include an expression for v1.6.0, but the one I have needs more work before I consider it PR-worthy. If it takes some time to get this PR merged I may add it as I will be working on it in the meantime.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/117881
base-commit: 7f5bf274d1fca4c5eae59fc2d1b555e159b13b59
