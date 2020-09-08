From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: enable static build on musl
Date: Tue, 08 Sep 2020 05:37:31 +0000
Message-ID: <97376.c688629474@nixpkgs.nixlore.dev>
In-Reply-To: <97376@nixpkgs.nixlore.dev>
References: <97376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97376#issuecomment-688629474
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be two things weird about the dropbear builds:
1. On AArch64, pkgsMusl build result segfaults. Because of my earlier misunderstanding, I thought that this was a problem with static builds, but it seems to be a problem with dynamically linking musl.
2. On every platform, pkgsStatic.dropbear has two zlib dependencies although it should be stand-alone:
```
$ nix-store -qR /nix/store/k045f3c3150awvszinpzqs0wp3q723fa-dropbear-2020.80-x86_64-unknown-linux-musl
/nix/store/pq3ii5xns1zs8lvr0276ybgqxv5r9zvy-zlib-1.2.11-x86_64-unknown-linux-musl
/nix/store/mnzfxzbwww1f2xshcg3vlx59zwc08343-zlib-1.2.11-x86_64-unknown-linux-musl-dev
/nix/store/k045f3c3150awvszinpzqs0wp3q723fa-dropbear-2020.80-x86_64-unknown-linux-musl
```

I need to re-evaluate whether these changes actually help with the problems, or am I imagining things.
