From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 15.0.1 -> 16.0.0
Date: Thu, 17 Aug 2023 14:49:24 +0000
Message-ID: <241047.r1582806672@nixpkgs.nixlore.dev>
In-Reply-To: <241047@nixpkgs.nixlore.dev>
References: <241047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241047#pullrequestreview-1582806672
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Here's a diff that makes it work again:

```
pkgs/top-level/all-packages.nix --- Text (1MiB exceeded DFT_BYTE_LIMIT)
8650   halide = callPackage ../development/compilers/halid 8650   halide = callPackage ../development/compilers/halid
.... e {                                                   .... e {
8651     llvmPackages = llvmPackages_14;                   8651     llvmPackages = llvmPackages_16;
8652   };                                                  8652   };
```

Halide tracks LLVM releases, so it's better to use LLVM 16 with Halide 16.
