From: "eljojo" <eljojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update aacgain to more modern fork.
Date: Tue, 13 Sep 2022 21:09:02 +0000
Message-ID: <191114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191114
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored with @klautcomputing

###### Description of changes

This PR updates the fork of `aacgain`, from user `mulx` in GitLab (8 years old) to user `dgilman` in GitHub (~2 years old). This change is done so it can compile successfully on Mac.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Comments
I couldn't run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`, it failed with
```
$ nix-env --option system aarch64-darwin -f /Users/jojo/.cache/nixpkgs-review/rev-b950a01df09c9d9f617c9d626c133bd5ce4bc7ef/nixpkgs -qaP --xml --out-path --show-trace
error: attribute 'aarch64-darwin' missing

       at /Users/jojo/.cache/nixpkgs-review/rev-b950a01df09c9d9f617c9d626c133bd5ce4bc7ef/nixpkgs/pkgs/applications/graphics/sane/backends/brscan4/default.nix:15:9:

           14|   version = "0.4.10-1";
           15|   src = {
             |         ^
```
On Linux I made more progress, but it still failed:
```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/jojo/.cache/nixpkgs-review/rev-18e954345c8bfd32425c00a9fdebecb92717ee89-1/nixpkgs 3a2ee46ee0a3511ab81657f4f3b6b169cabced1d
Preparing worktree (detached HEAD 3a2ee46ee0a)
Updating files: 100% (31831/31831), done.
HEAD is now at 3a2ee46ee0a Merge pull request #184572 from vojta001/flipper
$ nix-env --option system x86_64-linux -f /home/jojo/.cache/nixpkgs-review/rev-18e954345c8bfd32425c00a9fdebecb92717ee89-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 18e954345c8bfd32425c00a9fdebecb92717ee89
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/jojo/.cache/nixpkgs-review/rev-18e954345c8bfd32425c00a9fdebecb92717ee89-1/nixpkgs -qaP --xml --out-path --show-trace --meta
7 packages updated:
aacgain (1.9.0 → 2.0.0) beets beets-unstable soundkonverter soundkonverter soundkonverter soundkonverter

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/jojo/.cache/nixpkgs-review/rev-18e954345c8bfd32425c00a9fdebecb92717ee89-1/build.nix
error: builder for '/nix/store/r2xwsj6986ivpphhfl29a60hmvlrfp31-review-shell.drv' failed with exit code 1;
       last 3 log lines:
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/gkxdmfacg7rvfibx4vzpyiqy4sbx852b-qtbase-5.15.5-dev
       >     /nix/store/hxwyg9v3xhxr8xvrgmd7na58xsh3q5ix-qtbase-5.15.5-dev
       For full logs, run 'nix log /nix/store/r2xwsj6986ivpphhfl29a60hmvlrfp31-review-shell.drv'.
2 packages marked as broken and skipped:
libsForQt512.soundkonverter libsForQt514.soundkonverter

5 packages built:
aacgain beets beets-unstable libsForQt5.soundkonverter libsForQt5_openssl_1_1.soundkonverter

$ nix-shell /home/jojo/.cache/nixpkgs-review/rev-18e954345c8bfd32425c00a9fdebecb92717ee89-1/shell.nix
these 4 paths will be fetched (0.55 MiB download, 2.67 MiB unpacked):
  /nix/store/5dlhkb2as8j03pp2f16blzh0yzh8lcmc-bash-interactive-5.1-p16-doc
  /nix/store/jjglfgj6jwb8chrjyxgiingjq35vfmk9-bash-interactive-5.1-p16-man
  /nix/store/kpvlvj6abv0lfk2pxi54nyw24pr8bji2-bash-interactive-5.1-p16-dev
  /nix/store/sjz7k58ab24vw97jib214cy0q02gc19r-bash-interactive-5.1-p16-info
copying path '/nix/store/sjz7k58ab24vw97jib214cy0q02gc19r-bash-interactive-5.1-p16-info' from 'https://cache.nixos.org'...
copying path '/nix/store/5dlhkb2as8j03pp2f16blzh0yzh8lcmc-bash-interactive-5.1-p16-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/jjglfgj6jwb8chrjyxgiingjq35vfmk9-bash-interactive-5.1-p16-man' from 'https://cache.nixos.org'...
copying path '/nix/store/kpvlvj6abv0lfk2pxi54nyw24pr8bji2-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
Error: detected mismatched Qt dependencies:
    /nix/store/gkxdmfacg7rvfibx4vzpyiqy4sbx852b-qtbase-5.15.5-dev
    /nix/store/hxwyg9v3xhxr8xvrgmd7na58xsh3q5ix-qtbase-5.15.5-dev
$ git worktree prune
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191114
base-commit: 19bb831cc27d7bfac268de9986964ff8f6d7f0e7
