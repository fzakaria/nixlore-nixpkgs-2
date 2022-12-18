From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: build ldb/sst_dump tools
Date: Sun, 18 Dec 2022 16:48:13 +0000
Message-ID: <206354.c1356834782@nixpkgs.nixlore.dev>
In-Reply-To: <206354@nixpkgs.nixlore.dev>
References: <206354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206354#issuecomment-1356834782
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though this breaks `pkgsStatic.rocksdb`:

```
installing
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
```

Probably have to skip the `patchelf` in this case.

@ofborg build pkgsStatic.rocksdb
