From: "dsalaza4" <dsalaza4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doas does not cross-compile
Date: Mon, 03 Apr 2023 16:04:31 +0000
Message-ID: <224490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224490
X-GitHub-Login: dsalaza4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`doas` command does not build on `aarch64-multiplatform` and `aarch64-multiplatform-musl`.

### Steps To Reproduce
```console
nix-shell -p pkgsCross.aarch64-multiplatform.doas
...
building
build flags: SHELL=/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash
yacc  parse.y
/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash: line 1: yacc: command not found
make: *** [<builtin>: parse.c] Error 127
error: builder for '/nix/store/qgi06mxsqjn08rnvklkh0q1ckwrpwzxf-doas-aarch64-unknown-linux-gnu-6.8.2.drv' failed with exit code 2;
       last 10 log lines:
       > Checking for login_cap_h ...              no.
       > Checking for __attribute__ ...             yes.
       > Checking for pam_appl_h ...               yes.
       > Using auth method                 pam.
       > Using persist method                      timestamp.
       > building
       > build flags: SHELL=/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash
       > yacc  parse.y
       > /nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash: line 1: yacc: command not found
       > make: *** [<builtin>: parse.c] Error 127
       For full logs, run 'nix log /nix/store/qgi06mxsqjn08rnvklkh0q1ckwrpwzxf-doas-aarch64-unknown-linux-gnu-6.8.2.drv'.
```
### Expected behavior

`doas` should compile properly for `aarch64-multiplatform` and `aarch64-multiplatform-musl`.

### Notify maintainers

@cole-h @cstrahan

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05.20230328.49079a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(nixos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224490
