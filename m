From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Sat, 07 Oct 2023 02:56:51 +0000
Message-ID: <259039.c1751575915@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1751575915
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related: #115363, [76552e9](https://github.com/NixOS/nixpkgs/commit/76552e95cc6679de7b690ef624135b71b3b326d7), [bugs.launchpad.net/ubuntu/+source/gcc-4.4/+bug/503448](https://bugs.launchpad.net/ubuntu/+source/gcc-4.4/+bug/503448)
> 
> Removing `hardeningEnable = [ "pie" ]` should fix this. PIE is already enabled by default with musl, except where it is broken.

Static executables aren't actually relocated, so PIE flags don't end up super relevant. It would be nice to have ASLR for this code, but it's not a trivial undertaking.

> I was curious as to whether aarch64 is broken at runtime with this PR, as discussed here: [#114953 (comment)](https://github.com/NixOS/nixpkgs/issues/114953#issuecomment-792344901). It turns out that the binaries are being unintentionally dynamically linked, but they appear to work fine.
> 
> On aarch64:
> 
> ```
> /nix/store/00jlpr14yzh1dshjrnss0ks5phcs2yk0-security-wrapper-aarch64-unknown-linux-musl/bin/security-wrapper: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/zrfsmv0cimq285d22yb5hhdsp7n872b5-musl-static-aarch64-unknown-linux-musl-1.2.3/lib/ld-musl-aarch64.so.1, not stripped
> ```
> 
> On x86_64:
> 
> ```
> /nix/store/amqald7kz3jlv82vmi9lbxgp81w7wl9q-security-wrapper-x86_64-unknown-linux-musl/bin/security-wrapper: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, not stripped
> ```

Is this downstream of dynamically-linked musl work maybe? We do actually want to exclude the dynamic linker here.
cc @alyssais
