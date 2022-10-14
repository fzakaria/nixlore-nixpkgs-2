From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git with override `withLibsecret = true` fails to build, tests fail
Date: Fri, 14 Oct 2022 02:32:59 +0000
Message-ID: <195891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195891
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `pkgs.git.override {withLibsecret = true;}`

### Build log

**[Full Logs](https://termbin.com/zw8s)**

```
error: builder for '/nix/store/01516izzw990xv1ggqhbffljnjrfqy0i-git-2.37.3.drv' failed with exit code 2;
       last 20 log lines:
       > t9901-git-web--browse.sh ........................... ok
       > t9903-bash-prompt.sh ............................... ok
       > t9902-completion.sh ................................ ok
       >
       > Test Summary Report
       > -------------------
       > t0021-conversion.sh                              (Wstat: 256 (exited 1) Tests: 42 Failed: 1)
       >   Failed test:  31
       >   Non-zero exit status: 1
       > t0050-filesystem.sh                              (Wstat: 0 Tests: 11 Failed: 0)
       >   TODO passed:   9-10
       > t3910-mac-os-precompose.sh                       (Wstat: 256 (exited 1) Tests: 25 Failed: 10)
       >   Failed tests:  1, 4, 6, 8, 11-16
       >   TODO passed:   23
       >   Non-zero exit status: 1
       > Files=959, Tests=24405, 966 wallclock secs (15.30 usr  3.52 sys + 751.97 cusr 1737.84 csys = 2508.63 CPU)
       > Result: FAIL
       > make[1]: *** [Makefile:56: prove] Error 1
       > make[1]: Leaving directory '/build/git-2.37.3/t'
       > make: *** [Makefile:3065: test] Error 2
       For full logs, run 'nix log /nix/store/01516izzw990xv1ggqhbffljnjrfqy0i-git-2.37.3.drv'.
```

### Notify maintainers

@primeos @wmertens @globin

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.14, NixOS, 22.11 (Raccoon), 22.11.20221009.34c5293`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195891
