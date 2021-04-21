From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcs: init at unstable-2021-04-07
Date: Wed, 21 Apr 2021 17:28:07 +0000
Message-ID: <120007.c824232292@nixpkgs.nixlore.dev>
In-Reply-To: <120007@nixpkgs.nixlore.dev>
References: <120007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120007#issuecomment-824232292
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brokenness on aarch64 might be related to https://github.com/Debian/dcs/blob/da46accc4d55e9bfde1a6852ac5a9e730fcbbb2c/index/myvarint.go#L115 -- `nix-build -A pkgsCross.aarch64-multiplatform.dcs` failed with:

```
index/merge.go:428:22: undefined: myPostingLast
index/read.go:289:9: undefined: myPostingList
index/read.go:299:9: undefined: myPostingAnd
index/read.go:309:9: undefined: myPostingOr
```
