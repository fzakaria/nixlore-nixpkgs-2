From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of extra-utils (in stage-1) fails
Date: Thu, 01 Dec 2022 17:11:55 +0000
Message-ID: <203780.c1334090427@nixpkgs.nixlore.dev>
In-Reply-To: <203780@nixpkgs.nixlore.dev>
References: <203780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203780#issuecomment-1334090427
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, good debugging progress! If I build the same derivation I get non-empty file:

```
$ nix build /nix/store/47hjj5alk43aws4z7zpps1ngi9fggh0j-e2fsprogs-1.46.5
$ LANG=C ls -lh /nix/store/47hjj5alk43aws4z7zpps1ngi9fggh0j-e2fsprogs-1.46.5/lib/libext2fs.so.2.4
-r-xr-xr-x 2 root root 476K Jan  1  1970 /nix/store/47hjj5alk43aws4z7zpps1ngi9fggh0j-e2fsprogs-1.46.5/lib/libext2fs.so.2.4
```

That probably means your derivation is built incorrectly or got corrupted on disk (sometimes filesystems zero-out files on disk on abrupt shutdowns before files land on disk). Does `nix` complain about your store integrity?

Simplest way to check it is:

```
$ nix store verify /nix/store/47hjj5alk43aws4z7zpps1ngi9fggh0j-e2fsprogs-1.46.5
$ nix store verify --all
```

Another thing you can try is to rebuild the package to see the difference:

```
$ nix build github:NixOS/nixpkgs/a2a777538d971c6b01c6e54af89ddd6567c055e8#e2fsprogs
$ nix build github:NixOS/nixpkgs/a2a777538d971c6b01c6e54af89ddd6567c055e8#e2fsprogs --rebuild
$ LANG=C ls -lh result/lib/libext2fs.so.2.4
-r-xr-xr-x 2 root root 476K Jan  1  1970 result/lib/libext2fs.so.2.4
```

If you get something else back we can dive into more details.
