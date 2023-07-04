From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eigen: Header files should be in $out/include not $out/include/eigen3
Date: Tue, 04 Jul 2023 16:20:58 +0000
Message-ID: <241517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241517
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Placing header files in a subdirectory of `$out/include` stops `NIX_CFLAGS_COMPILE` from working.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `echo '#include <Eigen/Core>' >eigen-test.cc`
2. `nix-shell --pure -p eigen pkg-config`
3. `g++ -c eigen-test.cc` --> eigen-test.cc:1:10: fatal error: Eigen/Core: No such file or directory
4. `g++ -c $(pkg-config --cflags eigen3) eigen-test.cc` --> OK

### Expected behavior
Library client programs should be buildable without using `pkg-config`.

### Additional context
```shellsession
$ echo $NIX_CFLAGS_COMPILE 
... -isystem /nix/store/w23kfp00x2lgwyqyjk23v6cn69zvsfsa-eigen-3.4.0/include ...
$ pkg-config --cflags eigen3
-I/nix/store/w23kfp00x2lgwyqyjk23v6cn69zvsfsa-eigen-3.4.0/include/eigen3
```
### Notify maintainers

@svanderburg @7c6f434c

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.114, NixOS, 22.11 (Raccoon), 22.11.4773.ea4c80b39be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(user): `"nixpkgs"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241517
