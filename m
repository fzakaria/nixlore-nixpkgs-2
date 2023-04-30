From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: Enable loongarch64-linux
Date: Sun, 30 Apr 2023 09:29:33 +0000
Message-ID: <229073.c1528980369@nixpkgs.nixlore.dev>
In-Reply-To: <229073@nixpkgs.nixlore.dev>
References: <229073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229073#issuecomment-1528980369
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  patches = lib.optionals stdenv.hostPlatform.isLoongArch64 [
    (fetchpatch {
      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sci-libs/openblas/files/openblas-0.3.21-fix-loong.patch?id=37ee4c70278eb41181f69e175575b0152b941655";
      hash = "sha256-iWy11l3wEvzNV08LbhOjnSPj1SjPH8RMnb3ORz7V+gc";
    })
  ];
```

xianyi/OpenBLAS#3626

It still doesn't fix the build on my machine, but it at least makes it last longer.
