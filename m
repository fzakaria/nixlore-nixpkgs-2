From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: 9.3.0 -> 9.4.0
Date: Wed, 05 Apr 2023 21:59:32 +0000
Message-ID: <214060.c1498210432@nixpkgs.nixlore.dev>
In-Reply-To: <214060@nixpkgs.nixlore.dev>
References: <214060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214060#issuecomment-1498210432
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where to document this. It's not a bug (existing pillow will work fine), just note for next time.

Our approach of patching `setup.py` won't work for Pillow>=9.5.0.

In [this commit](https://github.com/python-pillow/Pillow/commit/04cf5e2cfc5dc1676efd9f5c8d605ddfccb0f9ee), they interpret the value of `lib_root` and `include_root` as a _list_ of directories, not just a directory. The patch we have here fails silently, because strings are iterable, so it passes each letter on to `_add_directory(library_dirs, "a")`, which silently rejects paths that don't exist. The symptom is that Pillow can't find zlib.

`poetry2nix` reuses the Nixpkgs `preConfigure` on 9.5.0 source; that's how I experienced this error.

The solution is to change
```
-    libinclude = pkg: ''"${pkg.out}/lib", "${pkg.dev}/include"'';
+    libinclude = pkg: ''(["${pkg.out}/lib"], ["${pkg.dev}/include"])'';
```
but using environment variables (`C_INCLUDE_PATH` and `LIBRARY_PATH`) or pkg-config might be a more durable solution. Pillow's `setup.py` already supports both.

[pinging maintainers (y'all might find this useful)]: @goibhniu @prikhi @SuperSandro2000
