From: "mikelygee" <mikelygee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: biber fails to build on nixpkgs-unstable
Date: Fri, 19 Aug 2022 08:15:47 +0000
Message-ID: <187406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187406
X-GitHub-Login: mikelygee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
biber fails to build from nixpgs-unstable

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable" in flake.nix
1. Add texlive.combined.scheme-full to home.nix
2. Run nix flake update... and home-manager switch...

### Expected behavior
Expect everything to build without errors.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

$ nix flake update /home/mike/src/nixos-configs/mikebox-home-manager

$ home-manager switch --flake ~/src/nixos-configs/mikebox-home-manager#mike
error: builder for '/nix/store/a88ppq0s3yzw6d687iwps1bkfy5b4sgf-perl5.36.0-biber-2.17.drv' failed with exit code 255;
       last 10 log lines:
       >   Parse errors: Bad plan.  You planned 217 tests but ran 0.
       > t/utils.t               (Wstat: 65280 (exited 255) Tests: 0 Failed: 0)
       >   Non-zero exit status: 255
       >   Parse errors: Bad plan.  You planned 88 tests but ran 0.
       > t/xdata.t               (Wstat: 65280 (exited 255) Tests: 0 Failed: 0)
       >   Non-zero exit status: 255
       >   Parse errors: Bad plan.  You planned 12 tests but ran 0.
       > Files=52, Tests=0, 48 wallclock secs ( 0.26 usr  0.11 sys + 22.51 cusr 25.75 csys = 48.63 CPU)
       > Result: FAIL
       > Failed 48/52 test programs. 0/0 subtests failed.
       For full logs, run 'nix log /nix/store/a88ppq0s3yzw6d687iwps1bkfy5b4sgf-perl5.36.0-biber-2.17.drv'.
error: 1 dependencies of derivation '/nix/store/6rmhasapgmbi5a79ijclgbj5grbmmd30-texlive-combined-full-2021-final.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pkkvjvyzhk8j20j92sl5pfyxnnbih110-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rrdv71ankc4n9ga3cz1fz9qbh96apbmr-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i8ssf3vly9xkafyl3k97fgngn7yvpm3i-home-manager-generation.drv' failed to build
### Notify maintainers

@collares

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.05 (Quokka), 22.05.20220630.dbb62c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187406
