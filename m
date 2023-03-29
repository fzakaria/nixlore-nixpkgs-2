From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jetbrains.clion
Date: Wed, 29 Mar 2023 03:19:08 +0000
Message-ID: <223677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223677
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nix-build '<nixpkgs>' -A jetbrains.clion`

### Build log
```
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/2h515x04qwhhp2kh0m6g7239snn61j2b-clion-2022.3.3/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_crypt.cpython-38-x86_64-linux-gnu.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
/nix/store/sw36plhp82916wwg6i6097rkzza7d950-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/j8c544hm2sbf76z0myws
```
### Additional context

It's complaining about missing libcrypt.so.1. Probably similar to [#223476](https://github.com/NixOS/nixpkgs/issues/223476)?

### Notify maintainers

@edwtjo @mic92

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 23.05 (Stoat), 23.05pre466479.19cf008bb18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(xin): `"nixos, nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223677
