From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cura 5.2.1
Date: Thu, 22 Feb 2024 13:52:49 +0000
Message-ID: <208124.c1959495411@nixpkgs.nixlore.dev>
In-Reply-To: <208124@nixpkgs.nixlore.dev>
References: <208124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208124#issuecomment-1959495411
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the PR with:

```bash
gh pr checkout 208124
nix-build -A cura
```

It errored for me with:

```
qtOwnPathsHook
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
wrapping Qt applications in /nix/store/yl9gd12iwdw9qqkhyl285rh0am6yg9hj-cura-5.2.1/bin /nix/store/yl9gd12iwdw9qqkhyl285rh0am6yg9hj-cura-5.2.1/sbin /nix/store/yl9gd12iwdw9qqkhyl285rh0am6yg9hj-cura-5.2.1/libexec /nix/store/yl9gd12iwdw9qqkhyl285rh0am6yg9hj-cura-5.2.1/Applications
shrinking RPATHs of ELF executables and libraries in /nix/store/yl9gd12iwdw9qqkhyl285rh0am6yg9hj-cura-5.2.1
strip is /nix/store/wn31i3dzwahz6ccws8bs1nwyqrpgsvj7-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in  /nix/store/yl9gd12iwdw9qqkhyl285rh0am6yg9hj-cura-5.2.1/lib
patching script interpreter paths in /nix/store/yl9gd12iwdw9qqkhyl285rh0am6yg9hj-cura-5.2.1
checking for references to /build/ in /nix/store/yl9gd12iwdw9qqkhyl285rh0am6yg9hj-cura-5.2.1...

Builder called die: Cannot wrap '/nix/store/yl9gd12iwdw9qqkhyl285rh0am6yg9hj-cura-5.2.1/bin/cura_app.py' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/ck0nhyc1sadhb7v012va5xv2mhc7lc9c-hook/nix-support/setup-hook
213 wrapProgramShell /nix/store/ck0nhyc1sadhb7v012va5xv2mhc7lc9c-hook/nix-support/setup-hook
208 wrapProgram /nix/store/ck0nhyc1sadhb7v012va5xv2mhc7lc9c-hook/nix-support/setup-hook
49 wrapQtApp /nix/store/0fp3gss1l0hrfwacs5w6g3w6nawlhq65-hook/nix-support/setup-hook
92 _callImplicitHook /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
104 _eval /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
47 runHook /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
1268 fixupPhase /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
1398 genericBuild /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

error: builder for '/nix/store/3g1j6yspjddccv94d6z6hn2v1i6jb7h5-cura-5.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > 213 wrapProgramShell /nix/store/ck0nhyc1sadhb7v012va5xv2mhc7lc9c-hook/nix-support/setup-hook
       > 208 wrapProgram /nix/store/ck0nhyc1sadhb7v012va5xv2mhc7lc9c-hook/nix-support/setup-hook
       > 49 wrapQtApp /nix/store/0fp3gss1l0hrfwacs5w6g3w6nawlhq65-hook/nix-support/setup-hook
       > 92 _callImplicitHook /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
       > 104 _eval /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
       > 47 runHook /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
       > 1268 fixupPhase /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
       > 1398 genericBuild /nix/store/cp65c8nk29qq5cl1wyy5qyw103cwmax7-stdenv-linux/setup
       > 2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
       >
       For full logs, run 'nix log /nix/store/3g1j6yspjddccv94d6z6hn2v1i6jb7h5-cura-5.2.1.drv'.
```
