From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.11 -> 9.18.12
Date: Mon, 06 Mar 2023 08:20:56 +0000
Message-ID: <219333.c1455687736@nixpkgs.nixlore.dev>
In-Reply-To: <219333@nixpkgs.nixlore.dev>
References: <219333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219333#issuecomment-1455687736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests started (sometimes) failing on aarch64-linux on Hydra:
```
[ RUN      ] tlsdns_recv_half_send
[       OK ] tlsdns_recv_half_send
[ RUN      ] tlsdns_half_recv_send
[       OK ] tlsdns_half_recv_send
[ RUN      ] tlsdns_half_recv_half_send
netmgr/tlsdns.c:367: REQUIRE(sslctx != ((void *)0)) failed, back trace
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(+0x3bb38)[0xfffff7a3bb38]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(isc_assertion_failed+0x14)[0xfffff7a3ba6c]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(isc_nm_tlsdnsconnect+0x460)[0xfffff7a363d0]
/build/bind-9.18.12/tests/isc/.libs/lt-netmgr_test[0x40cee0]
/build/bind-9.18.12/tests/isc/.libs/lt-netmgr_test[0x40e8fc]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(isc__trampoline_run+0x1c)[0xfffff7a6431c]
/nix/store/d28cdic91i8y33297zhmm3ykvlz7md2w-glibc-2.35-224/lib/libc.so.6(+0x7bdb4)[0xfffff730bdb4]
/nix/store/d28cdic91i8y33297zhmm3ykvlz7md2w-glibc-2.35-224/lib/libc.so.6(+0xe289c)[0xfffff737289c]
FAIL netmgr_test (exit status: 134)


[ RUN      ] doh_recv_half_send_GET
[       OK ] doh_recv_half_send_GET
[ RUN      ] doh_recv_half_send_POST
[       OK ] doh_recv_half_send_POST
[ RUN      ] doh_recv_half_send_GET_TLS
FAIL doh_test (exit status: 255)
```
https://hydra.nixos.org/build/211627172#tabs-buildsteps

EDIT: more variations
```
[ RUN      ] tlsdns_recv_half_send
[       OK ] tlsdns_recv_half_send
[ RUN      ] tlsdns_half_recv_send
[       OK ] tlsdns_half_recv_send
[ RUN      ] tlsdns_half_recv_half_send
netmgr/tlsdns.c:367: REQUIRE(sslctx != ((void *)0)) failed, back trace
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(+0x3bb38)[0xfffff7a3bb38]
netmgr/tlsdns.c:367: REQUIRE(sslctx != ((void *)0)) failed, back trace
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(isc_assertion_failed+0x14)[0xfffff7a3ba6c]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(+0x3bb38)[0xfffff7a3bb38]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(isc_nm_tlsdnsconnect+0x460)[0xfffff7a363d0]
netmgr/tlsdns.c:367: REQUIRE(sslctx != ((void *)0)) failed, back trace
/build/bind-9.18.12/tests/isc/.libs/lt-netmgr_test[0x40cee0]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(+0x3bb38)[0xfffff7a3bb38]
/build/bind-9.18.12/tests/isc/.libs/lt-netmgr_test[0x40e8fc]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(isc__trampoline_run+0x1c)[0xfffff7a6431c]
/nix/store/d28cdic91i8y33297zhmm3ykvlz7md2w-glibc-2.35-224/lib/libc.so.6(+0x7bdb4)[0xfffff730bdb4]
/nix/store/d28cdic91i8y33297zhmm3ykvlz7md2w-glibc-2.35-224/lib/libc.so.6(+0xe289c)[0xfffff737289c]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(isc_assertion_failed+0x14)[0xfffff7a3ba6c]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(isc_assertion_failed+0x14)[0xfffff7a3ba6c]
/build/bind-9.18.12/lib/isc/.libs/libisc-9.18.12.so(isc_nm_tlsdnsconnect+0x460)[0xfffff7a363d0]
FAIL netmgr_test (exit status: 134)
```
