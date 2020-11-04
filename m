From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Wed, 04 Nov 2020 14:20:32 +0000
Message-ID: <102764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add pass-secret-service program. It makes it possible to use `pass` (Unix password manager) as a backend for libsecret (secret service) D-Bus API.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I ran `nix-review` but I don't know what to make out of this output..
```
$ nix-review rev init-pass-secret-service
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 12, done.
remote: Counting objects: 100% (12/12), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 12 (delta 5), reused 7 (delta 5), pack-reused 0
Unpacking objects: 100% (12/12), 44.49 KiB | 555.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   f1c65de110f..e33473286ac  master     -> refs/nixpkgs-review/0
$ git worktree add /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/nixpkgs e33473286ac4165f23c09e5c95c044bfd32cb439
Preparing worktree (detached HEAD e33473286ac)
Updating files: 100% (23093/23093), done.
HEAD is now at e33473286ac Merge pull request #102742 from r-ryantm/auto-update/precice
$ nix-env -f /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit d97f2e6d8ad4b0132f672628a3ed9f982f584a66
Auto-merging pkgs/top-level/python-packages.nix
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/nixpkgs -qaP --xml --out-path --show-trace --meta
error: while querying the derivation named 'pass_secret_service-unstable-2020-04-12':
while evaluating the attribute 'out.outPath' at /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/nixpkgs/lib/customisation.nix:156:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'pass_secret_service-unstable-2020-04-12' at /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:110:5:
while evaluating the attribute 'out.outPath' at /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/nixpkgs/lib/customisation.nix:156:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python3.8-pypass-0.2.1' at /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:110:5:
while evaluating 'chooseDevOutputs' at /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/nixpkgs/lib/attrsets.nix:475:22, called from undefined position:
undefined variable 'gnupg' at /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/nixpkgs/pkgs/development/python-modules/pypass/default.nix:36:5
19260 packages removed:
pastebinit (†1.5) pastel (†0.8.0) pastesrht (†0.11.2) pasystray (†0.7.1) .........clip...........

Nothing changed
$ nix-shell /home/jluttine/.cache/nixpkgs-review/rev-d97f2e6d8ad4b0132f672628a3ed9f982f584a66-1/shell.nix
```
(I removed `gnupg` after running that as `nix-review` complained about it.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102764
base-commit: da04a8e39741bbf336344b75b9842f2a7dc76ac1
