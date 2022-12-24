From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separate-debug-info setup hook: strip debug symbols from static libs
Date: Sat, 24 Dec 2022 05:22:38 +0000
Message-ID: <164520.c1364464644@nixpkgs.nixlore.dev>
In-Reply-To: <164520@nixpkgs.nixlore.dev>
References: <164520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164520#issuecomment-1364464644
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducer:
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.pkgsStatic.openssl.overrideAttrs (old: {
  separateDebugInfo = true;
})
```
Resulting drv:
- `/nix/store/pv05dxdm7mfi67q16qzppb4vnmcixa5q-openssl-static-x86_64-unknown-linux-musl-3.0.7-bin`
- `/nix/store/ark20hbj0kpyd34b77flcf59ia9anky5-openssl-static-x86_64-unknown-linux-musl-3.0.7-debug`

Size of openssl binary (apparently unstripped given `file` output on it):
```
❯ du -hs openssl-unstripped                                                                                                       
5,6M	openssl-unstripped
```
After *manual* stripping using `strip --strip-debug`:
```
❯ du -hs openssl                                                                                                   
5,6M	openssl
```
It seems to be working as intended.
