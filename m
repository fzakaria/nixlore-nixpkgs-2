From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2 and python3: build unoptimized bytecode again
Date: Wed, 28 Apr 2021 19:16:55 +0000
Message-ID: <120858.c828713995@nixpkgs.nixlore.dev>
In-Reply-To: <120858@nixpkgs.nixlore.dev>
References: <120858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120858#issuecomment-828713995
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for what it's worth, I pulled this PR and built it on two different architectures:
```
model name	: Intel(R) Core(TM) i5-7200U CPU @ 2.50GHz
model name	: AMD Ryzen 7 5800X 8-Core Processor
```

and I got:
```
$ nix-build . -A python37
/nix/store/j7i1899n9bszm3lchg5az4d5zg56imw5-python3-3.7.10
$ nix-store --dump $(nix-build . -A python37) | md5sum
52dc7b6e6218c89321b14f7da8424721  -
```
On both.

Edit:

python36 is not reproducible:
```
$ nix-build . -A python36
/nix/store/gc1ff70smc6rzwzkba6g2i72v18x90j6-python3-3.6.13
$ nix-store --dump $(nix-build . -A python36) | md5sum # amd
720902728f46368412b725177e0190d3  -
$ nix-store --dump $(nix-build . -A python36) | md5sum # intel
fbb37b670e6e91af2c2675d079a53dbb  -
```

python38 is reproducible.
