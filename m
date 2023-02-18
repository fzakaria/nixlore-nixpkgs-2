From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.iproute2
Date: Sat, 18 Feb 2023 02:05:19 +0000
Message-ID: <216904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216904
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
- `nix-shell -p pkgsStatic.iproute2`
- `nix build github:nixos/nixpkgs/nixos-unstable#pkgsStatic.iproute2`
- `nix build github:nixos/nixpkgs/nixos-22.11#pkgsStatic.iproute2`

### Build log

```
iproute2-static-x86_64-unknown-linux-musl>     CC       tc_core.o
iproute2-static-x86_64-unknown-linux-musl>     CC       tc_red.o
iproute2-static-x86_64-unknown-linux-musl>     CC       tc_cbq.o
iproute2-static-x86_64-unknown-linux-musl>     CC       tc_estimator.o
iproute2-static-x86_64-unknown-linux-musl>     CC       tc_stab.o
iproute2-static-x86_64-unknown-linux-musl>     CC       tc_qevent.o
iproute2-static-x86_64-unknown-linux-musl>     AR       libtc.a
iproute2-static-x86_64-unknown-linux-musl>     LINK     tc
iproute2-static-x86_64-unknown-linux-musl>     CC       m_xt.so
iproute2-static-x86_64-unknown-linux-musl> In file included from ../include/uapi/linux/netfilter_ipv4/ip_tables.h:21,
iproute2-static-x86_64-unknown-linux-musl>                  from m_xt.c:19:
iproute2-static-x86_64-unknown-linux-musl> ../include/uapi/linux/if.h:134: warning: "IFF_VOLATILE" redefined
iproute2-static-x86_64-unknown-linux-musl>   134 | #define IFF_VOLATILE    (IFF_LOOPBACK|IFF_POINTOPOINT|IFF_BROADCAST|IFF_ECHO|\
iproute2-static-x86_64-unknown-linux-musl>       |
iproute2-static-x86_64-unknown-linux-musl> In file included from m_xt.c:16:
iproute2-static-x86_64-unknown-linux-musl> /nix/store/fwk9zwznw2z3d144nxdp2ayygshs8s3y-x86_64-unknown-linux-musl-stage-final-gcc-11.3.0/x86_64-unknown-linux-musl/sys-include/net/if.h:48: note: this is the location of the previous definition
iproute2-static-x86_64-unknown-linux-musl>    48 | #define IFF_VOLATILE (IFF_LOOPBACK|IFF_POINTOPOINT|IFF_BROADCAST| \
iproute2-static-x86_64-unknown-linux-musl>       |
iproute2-static-x86_64-unknown-linux-musl> /nix/store/cb3my6hp6siywsnd0321f0ir1g7931zw-x86_64-unknown-linux-musl-binutils-2.39/bin/x86_64-unknown-linux-musl-ld: /nix/store/fwk9zwznw2z3d144nxdp2ayygshs8s3y-x86_64-unknown-linux-musl-stage-final-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-musl/11.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
iproute2-static-x86_64-unknown-linux-musl> /nix/store/cb3my6hp6siywsnd0321f0ir1g7931zw-x86_64-unknown-linux-musl-binutils-2.39/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
iproute2-static-x86_64-unknown-linux-musl> collect2: error: ld returned 1 exit status
iproute2-static-x86_64-unknown-linux-musl> make[1]: *** [Makefile:171: m_xt.so] Error 1
iproute2-static-x86_64-unknown-linux-musl> rm emp_ematch.lex.c
iproute2-static-x86_64-unknown-linux-musl> make: *** [Makefile:76: all] Error 2
```

### Additional context

Adding `"TC_CONFIG_NO_XT=y"` to `iproute2`'s `makeFlags` avoids the issue. I have no clue what other effects this has, as I'm not familiar with the `tc` tool.

### Notify maintainers

@primeos @eelco @fpletz @globin 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2, NixOS, 22.11 (Raccoon), 22.11.20230106.2dea899`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216904
