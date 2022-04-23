From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsForQt514.qt5.qtwebengine fails to build on master
Date: Sat, 23 Apr 2022 18:53:53 +0000
Message-ID: <169996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169996
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

libsForQt514.qt5.qtwebengine currently fails to build locally and on [hydra](https://hydra.nixos.org/build/174137848).
[Build log on hydra](https://hydra.nixos.org/build/174137848/nixlog/3)

The interessting line seems to be:
```
/nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: /nix/store/ggj5c9a57qs8i83rxwv34hiz7jgm8hml-x265-3.5/lib/libx265.so.199: undefined reference to `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29'
collect2: error: ld returned 1 exit status
```
The last successful build on hydra was linked to e1118817a12dba39081d9e70ae52dd38aa184c2e. After that it seems to fail (starting with ba88a5afa6fff7710c17b5423ff9d721386c4164)

Bisecting takes forever. I would hazard a guess that it has to do with 95af2245a32f8e1310ad4e3bf50b76d86ddbbc0a and PR #168737 which broke some other packages as well.

EDIT:
```
# git bisect --first-parent
95af2245a32f8e1310ad4e3bf50b76d86ddbbc0a is the first bad commit
commit 95af2245a32f8e1310ad4e3bf50b76d86ddbbc0a
Merge: 212dde2609b 70d726c2a51
Author: Martin Weinelt <mweinelt@users.noreply.github.com>
Date:   Sun Apr 17 20:38:16 2022 +0200
```
EDIT2:
The error seems to stem from the c++ upgrade. The error message is referenced e.g. here https://github.com/JuliaLang/julia/issues/40703.

### Steps To Reproduce
Steps to reproduce the behavior:
1. checkout nixpkgs master
2. nix-build -A libsForQt514.qt5.qtwebengine .

### Expected behavior

Build should succeed.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05.20220417.862c63f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169996
