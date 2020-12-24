From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: Update GitHub hash
Date: Thu, 24 Dec 2020 11:48:36 +0000
Message-ID: <107511.c750860048@nixpkgs.nixlore.dev>
In-Reply-To: <107511@nixpkgs.nixlore.dev>
References: <107511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107511#issuecomment-750860048
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-prefetch-git` computes `fetchgit` checksum, however we use `fetchFromGitHub` (a different function) for which from what I can tell the checksum that was here before is correct. Note that ofborg lists the checksum that was previously listed in a file even when ignoring binary cache:

```
hash mismatch in fixed-output derivation '/nix/store/7aqljmqv7al8i2rb0y736gj220fg8ydx-source':
  wanted: sha256:1kyj62wp4sd8629r1gx5ggnkkjfkwvggj98d6cwlx14y3iri0l87
  got:    sha256:0m3brd5jx7w07h8vxvvcmbyrlnadrx6hra3cvx6grzv6rin89liv
```

The checksum you have provided will work on your computer, as the output checksum matches something that was already fetched (due to using `nix-prefetch-git` beforehand).
