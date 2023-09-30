From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Sat, 30 Sep 2023 18:52:33 +0000
Message-ID: <243242.c1741835837@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1741835837
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause of this bug appears to be that gcc doesn't support the `-static-pie` argument on 32-bit ARM or RISC-V. The argument is accepted, but doesn't actually do anything. On x86_64, [`-static-pie` causes `-static -pie --no-dynamic-linker -z text`](https://github.com/gcc-mirror/gcc/blob/fd35d72a3dcd5ba14d81a1890236acd0145497e1/gcc/config/i386/gnu-user64.h#L67) to be passed to the linker (with slight variations on the other supported architectures).

In systemd, they noticed something wasn't quite right with `-static-pie`, and therefore they manually pass most of these arguments to the linker, see:
https://github.com/systemd/systemd/blob/cb88da825460c410139a9a3041af849ee2d01d5b/src/boot/efi/meson.build#L156-L158

Notably though, they don't pass `-pie`. The reason for this is that pretty much every distribution except for nixpkgs builds gcc with `--enable-default-pie`, so `-pie` is passed to the linker even without `-static-pie`. (edit: systemd does pass `-pie`, but it comes before `-static-pie` so it doesn't work unless PIE is enabled by default)

This raises several questions about how this should be fixed:
* If manually passing `-pie --no-dynamic-linker -z text` is enough to make static PIE work, why doesn't gcc support `-static-pie` on more architectures?
* Should systemd pass `-Wl,-pie` to work around this gcc issue?
* Why don't we build gcc with `--enable-default-pie` in nixpkgs? We have the `pie` hardening option that is disabled by default (except on musl) because it apparently caused problems. Would these same problems occur with `--enable-default-pie`? If so, how do other distributions not run into these problems?
