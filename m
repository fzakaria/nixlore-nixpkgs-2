From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-16_x: 16.5.0 -> 16.6.0
Date: Sun, 08 Aug 2021 01:50:43 +0000
Message-ID: <132013.c894730172@nixpkgs.nixlore.dev>
In-Reply-To: <132013@nixpkgs.nixlore.dev>
References: <132013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132013#issuecomment-894730172
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are the same hash, just in different base. For instance [node-v16.6.0](https://nodejs.org/dist/v16.6.0/SHASUMS256.txt.asc) has
```
5c5714a08b0881f37b57ab1f1b4801a1af316a2aea17faedc9c2d43247c7b9d9  node-v16.6.0.tar.xz
```
in base32, it's equivalent to
```
$ nix to-base32 --type sha256 5c5714a08b0881f37b57ab1f1b4801a1af316a2aea17faedc9c2d43247c7b9d9
1ndrqx3k5m62r7nzl5za59m33bx10541n7xbaxxz7088ifh18msw
```

>Just wondering where you get the checksum from?

Usually, I use `lib.fakeSha256` as placeholder and see what hash nix expects
