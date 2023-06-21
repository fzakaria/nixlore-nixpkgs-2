From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconvReal: implement ABI compatibility on Darwin
Date: Wed, 21 Jun 2023 14:32:02 +0000
Message-ID: <238993.c1600951251@nixpkgs.nixlore.dev>
In-Reply-To: <238993@nixpkgs.nixlore.dev>
References: <238993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238993#issuecomment-1600951251
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libiconvReal after this commit:

```console
$ nix build .#libiconvReal
$ otool -L ./result/lib/libiconv.2.dylib
./result/lib/libiconv.2.dylib:
	/nix/store/i7xdmh2v362nn88jnqgzpnvpx8qfjs8b-libiconv-1.16/lib/libiconv.2.dylib (compatibility version 9.0.0, current version 9.1.0)
	/nix/store/i7xdmh2v362nn88jnqgzpnvpx8qfjs8b-libiconv-1.16/lib/libcharset.1.dylib (compatibility version 2.0.0, current version 2.0.0, reexport)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
$ nm ./result/lib/libiconv.2.dylib | rg iconv
00000000000e4088 D __libiconv_version
000000000000437c T _iconv
0000000000004ae4 T _iconv_canonicalize
00000000000043a0 T _iconv_close
0000000000003374 T _iconv_open
00000000000043b8 T _iconv_open_into
0000000000004750 T _iconvctl
00000000000048a0 T _iconvlist
0000000000017b5c t _libiconv_relocate
0000000000017c40 t _libiconv_relocate2
0000000000017a94 T _libiconv_set_relocation_prefix
```

This is libiconv extracted from the dyld cache on a macOS 13.4 system.

```console
$ otool -L libiconv.2.dylib
libiconv.2.dylib:
	/usr/lib/libiconv.2.dylib (compatibility version 7.0.0, current version 7.0.0)
	/usr/lib/libcharset.1.dylib (compatibility version 2.0.0, current version 2.0.0, reexport)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1319.100.3)
$ nm libiconv.2.dylib
00000001d8ce15c0 D __libiconv_version
000000018bdc80e0 T _iconv
000000018bddba50 s _iconv_2VersionNumber
000000018bddba20 s _iconv_2VersionString
000000018bdc8558 T _iconv_canonicalize
000000018bdc8104 T _iconv_close
000000018bdc7064 T _iconv_open
000000018bdc8120 T _iconvctl
000000018bdc8284 T _iconvlist
000000018bddb89c T _libiconv_set_relocation_prefix
```

I believe the `_iconv_2VersionNumber` and `_iconv_2VersionString` symbols are private, so they should not affect compatibility. The additional symbols from libiconv 1.16 also should not be an issue since it is very unlikely Apple will be updating their libiconv past 1.11.

The version differences appear to be an artifact of how libtool implements versioning on Darwin. Apple’s libiconv s 6:0:4 while 1.16 is 8:1:6, which should be compatible according to the [libtool documentation][versioning].

[versioning]: https://www.gnu.org/software/libtool/manual/libtool.html#Libtool-versioning
