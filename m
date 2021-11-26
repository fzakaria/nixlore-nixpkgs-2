From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libresolv: fix build on aarch64-darwin
Date: Fri, 26 Nov 2021 21:28:44 +0000
Message-ID: <147453.c980441640@nixpkgs.nixlore.dev>
In-Reply-To: <147453@nixpkgs.nixlore.dev>
References: <147453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147453#issuecomment-980441640
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you explain a bit, what is the issue here?

A handful of packages depend explicitly on `libresolv` regardless of platform (see #134292). Like I said, I’m open to other solutions (including changing those derivations to remove the dependency).

> You've said that the `libresolv` doesn't build on aarch64-darwin, so I assumed that the we might be using an impure libresolv from /usr/lib instead of the Open Source build, but that's not the case. How can `libresolv` be broken if the stdenv is not?

As far as I can tell, `libresolv` on aarch64-darwin is the system one. The `installname` in the `tbd` file points to `/usr/lib/libresolv.9.dylib`. You can see the difference comparing binaries linked for the two platforms. I assume `stdenv` that’s why `stdenv` is not broken on aarch64-darwin.

```
# aarch64-darwin
$ otool -L (command -v rg)
/etc/profiles/per-user/reckenrode/bin/rg:
	/nix/store/4cq6zxqlgvi7sj07lmr0bv1y8rl2ycp1-pcre2-10.36/lib/libpcre2-8.0.dylib (compatibility version 11.0.0, current version 11.1.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
	/usr/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
	/nix/store/c7lpgqfw4izdxspdy8s94rd9hwlpw78s-libiconv-50/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)

# x86_64-darwin
/etc/profiles/per-user/reckenrode/bin/rg:
	/nix/store/6qa9a0rdraqzqj004xgk5wnnhkh65n4d-pcre2-10.36/lib/libpcre2-8.0.dylib (compatibility version 11.0.0, current version 11.1.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
	/nix/store/afpdl5r9jnb8bx42nzpqi0c6g1flwldg-Libsystem-1238.60.2/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
	/nix/store/015rgxn5xx5awkz48yhh9c9n1bsvvivm-libiconv-50/lib/libiconv.dylib (compatibility version 7.0.0, current version 7.0.0)
```
