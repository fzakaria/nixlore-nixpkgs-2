From: "jackwoodside" <jackwoodside@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clisp fails to build
Date: Tue, 20 Dec 2022 01:13:55 +0000
Message-ID: <206958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206958
X-GitHub-Login: jackwoodside
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *clisp*

### Build log
```
base/lisp.run -B . -M base/lispinit.mem -norc -q -i i18n/i18n -i syscalls/posix -i regexp/regexp -i readline/readline -x (saveinitmem "base/lispinit.mem")
;; Loading file /build/clisp-2.49/builddir/i18n/i18n.fas ...
;; Loaded file /build/clisp-2.49/builddir/i18n/i18n.fas
;; Loading file /build/clisp-2.49/builddir/syscalls/posix.fas ...
;; Loaded file /build/clisp-2.49/builddir/syscalls/posix.fas
;; Loading file /build/clisp-2.49/builddir/regexp/regexp.fas ...
;; Loaded file /build/clisp-2.49/builddir/regexp/regexp.fas
;; Loading file /build/clisp-2.49/builddir/readline/readline.fas ...
*** - FFI::FIND-FOREIGN-VARIABLE: foreign variable
      #<FOREIGN-VARIABLE "rl_readline_state" #x00007FFFF7FBC640> does not have
      the required size or alignment

./clisp-link: failed in /build/clisp-2.49/builddir
make: *** [Makefile:2623: base] Error 1
error: builder for '/nix/store/rbykd92038rp80a71diyxqmbiz4m8f60-clisp-2.49.drv' failed with exit code 2;
```
### Notify maintainers
@7c6f434c

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 23.05 (Stoat), 23.05pre435935.04f574a1c0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(user): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206958
