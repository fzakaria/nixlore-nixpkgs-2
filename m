From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elfutils: 0.188 -> 0.189 breaks cgo golang builds
Date: Wed, 22 Mar 2023 13:59:45 +0000
Message-ID: <222528.c1479618398@nixpkgs.nixlore.dev>
In-Reply-To: <222528@nixpkgs.nixlore.dev>
References: <222528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222528#issuecomment-1479618398
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's an `elfutils` bug. `ZSTD_decompress` symbol is an external symbol from `zstd` package. It's explicitly listed in `libelf.pc` and `libdw.pc`:

```
/nix/store/yhvgkbm7y4iv69qyxcsxazgd7ymixqm2-elfutils-0.189-dev/lib/pkgconfig/libdw.pc:Requires.private: zlib liblzma libzstd
/nix/store/yhvgkbm7y4iv69qyxcsxazgd7ymixqm2-elfutils-0.189-dev/lib/pkgconfig/libelf.pc:Requires.private: zlib libzstd
```

You might want to:
1. explore what pulls in incomplete list of libraries for linking
2. pull in `zstd`
3. [optional] explore `pkgsStatic.*` package set as a consistent set of packages for static linking.
