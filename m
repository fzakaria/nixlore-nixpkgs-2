From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Sat, 07 Oct 2023 01:13:06 +0000
Message-ID: <259039.c1751541949@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1751541949
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On armv6l, we get unintended dynamic linking like on aarch64, but we also get a segfault at runtime.
```
/nix/store/i1ycacmg5s9x1kw84jw9rf724rpb88sb-security-wrapper-armv6l-unknown-linux-musleabihf/bin/security-wrapper: ELF 32-bit LSB pie executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/5vs5w64197gchjiygg5lvhhf9v5r8a13-musl-static-armv6l-unknown-linux-musleabihf-1.2.3/lib/ld-musl-armhf.so.1, not stripped
```
