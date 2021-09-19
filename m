From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] mandoc: 1.14.5 -> 1.14.6
Date: Sun, 19 Sep 2021 19:14:46 +0000
Message-ID: <138560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138560
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There's soon to be a new mandoc release (1.14.6). This updates mandoc to the release candidate and irons out a few issues (compilation with `pkgsLLVM`, `pkgsMusl` and `pkgsStatic`).

The most interesting new feature for us is the clarification that `READ_ALLOWED_PATH` (formerly `HOMEBREWDIR`) can be used for NixOS to build a lookup db for man pages. Using this, I have replaced `man-db` including the `generateCaches` feature of the NixOS module completely with `mandoc`.  ~~I plan to upstream the module for this with this release.~~ The resulting module is included in this PR. Related discussion on the mandoc mailing list:

* <https://inbox.vuxu.org/mandoc-tech/c9932669-e9d4-1454-8708-7c8e36967e8e@systemli.org/T/>
*  <https://inbox.vuxu.org/mandoc-tech/20210906171231.GF83680@athene.usta.de/T/>

This release candidate is intended to test if any problems occur, so please do try out this branch and test if your (maybe fringe) `mandoc` use cases still work:

> If possible, it might be wise to also do brief *manual* checks of your
> favourite features.  The regression suite doesn't cover everything,
> and it would be sad if you were to discover after release that something
> important for you or for the users of your port got broken.

~~We have at least until 2021-09-23 to relay any problems to upstream.~~ This period has now passed, the proper release has been published, but not yet announced (as of 2021-09-23 19:26 UTC).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138560
base-commit: c12d591720498da31c4efe8c94cdf5649593f2f9
