From: "tsmanner" <tsmanner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC with -r fails on gcc 8 and earlier
Date: Thu, 29 Oct 2020 22:45:23 +0000
Message-ID: <101956.c719066314@nixpkgs.nixlore.dev>
In-Reply-To: <101956@nixpkgs.nixlore.dev>
References: <101956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101956#issuecomment-719066314
X-GitHub-Login: tsmanner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing some more digging and experimenting: it looks like including `pkgs.glibc.static` helps `ld` find `libc` and `libm`, but `libgcc_s` is still missing.  Doing a diff of the output of `g++ -v` in each environment, to inspect the search paths, it looks like `pkgs.glibc.static` included the following new path there, which contains `libm.a` and `libc.a`.

`/nix/store/621bazyaka30fnswdni4a4qr4x0zxa1f-glibc-2.30-static/lib`

Is there some equivalent derivation that yields a `libgcc_s.a`?  It seems, at the moment, like this may be solvable by just adding some `buildInput`s for these static libraries.  I am not certain whether I can complete the compile with these versions of the static libraries, as I will eventually need to run this on pre-ABI change gcc4.8, since it's in use in some development environments at $dayjob, and I fear I'll need non-standard, or locally compiled, versions of those static libraries in order to link.
