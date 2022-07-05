From: "prolic" <prolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cdparanoia fails to cross-build
Date: Tue, 05 Jul 2022 02:18:45 +0000
Message-ID: <180188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180188
X-GitHub-Login: prolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build a haskell binary, full code is here: https://github.com/prolic/futr/pull/5/

I receive this output:
```bash
checking build system type... x86_64-unknown-linux-gnu
checking host system type... Invalid configuration `x86_64-unknown-linux-musl': machine `x86_64-unknown-linux' not recognized
configure: error: /nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/bash ./config.sub x86_64-unknown-linux-musl failed
error: builder for '/nix/store/5d9nljyh7b1l1k0z87sxsrc2llcl3rsn-cdparanoia-III-x86_64-unknown-linux-musl-10.2.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/gx0zgihqg15n4m5a1cxcfpdcsh913i15-gst-plugins-base-x86_64-unknown-linux-musl-1.20.0.drv' failed to build
building '/nix/store/w9wpms71vajryqa6gj4z5pdybini1360-check-x86_64-unknown-linux-musl-0.15.2.drv'...
error: 1 dependencies of derivation '/nix/store/1llwkwdfdszdkj1ksa3z3x1hxd93np6m-pipewire-x86_64-unknown-linux-musl-0.3.48.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sl0f4hflj1q99mlhnj8c9256wnkngc54-SDL2-x86_64-unknown-linux-musl-2.0.20.drv' failed to build
building '/nix/store/q634r32g97vkv00wjh17ks9jlb2jyk37-cracklib-x86_64-unknown-linux-musl-2.9.7.drv'...
error: 1 dependencies of derivation '/nix/store/48ygxvbfn2gnfkd0crvd2ldzn6fwgpl3-sdl2-lib-sdl2-x86_64-unknown-linux-musl-2.5.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lx4qjm9mdw44v3030bbgn4mi46ck0k2c-x86_64-unknown-linux-musl-sdl2-lib-sdl2-2.5.3.3-config.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m3kz0jzgk3bnsbfaxapq1i69bi5jf104-monomer-lib-monomer-x86_64-unknown-linux-musl-1.4.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8za7f887pbqifrrj7kzw0gnvxb15x0kp-x86_64-unknown-linux-musl-monomer-lib-monomer-1.4.1.0-config.drv' failed to build
error: 1 dependencies of derivation '/nix/store/waci47h76ix65h49fd4ap29q913aypgs-futr-exe-futr-x86_64-unknown-linux-musl-0.1.0.0.drv' failed to build
nix-build  14,90s user 1,98s system 117% cpu 14,398 total
```

Might be related to https://github.com/NixOS/nixpkgs/pull/171046

@Ericson2314 @vcunat @r-burns @JohnAZoidberg

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-121-generic, Ubuntu, 20.04.4 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(sasa): `"nixpkgs-21.11pre318361.a3a23d9599b"`
 - nixpkgs: `/home/sasa/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180188
