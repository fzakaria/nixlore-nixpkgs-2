From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pricehist: init at 1.4.6
Date: Thu, 07 Sep 2023 13:10:09 +0000
Message-ID: <253302.c1710124965@nixpkgs.nixlore.dev>
In-Reply-To: <253302@nixpkgs.nixlore.dev>
References: <253302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253302#issuecomment-1710124965
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot test this on `nixpkgs-review` because I get the following:
```
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/bjorn/.cache/nixpkgs-review/pr-253302-3/nixpkgs nixpkgs-overlays=/tmp/tmplynqvbai -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
Nothing to be built.
```
So I had to fetch the PR:
```
> git fetch upstream pull/253302/head:pricehist
remote: Enumerating objects: 14, done.
remote: Counting objects: 100% (14/14), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 14 (delta 2), reused 8 (delta 2), pack-reused 0
Unpacking objects: 100% (14/14), 208.48 KiB | 1.01 MiB/s, done.
From https://github.com/nixos/nixpkgs
 * [new ref]                   refs/pull/253302/head -> pricehist
> git checkout pricehist
Switched to branch 'pricehist'
> nix build .#pricehist
> ./result/bin/pricehist fetch ecb EUR/AUD -s 2023-08-15 -e 2023-08-22
date,base,quote,amount,source,type
2023-08-15,EUR,AUD,1.6888,ecb,reference
2023-08-16,EUR,AUD,1.6895,ecb,reference
2023-08-17,EUR,AUD,1.6931,ecb,reference
2023-08-18,EUR,AUD,1.6999,ecb,reference
2023-08-21,EUR,AUD,1.6995,ecb,reference
2023-08-22,EUR,AUD,1.6878,ecb,reference
> nix build .#python311Packages.curlify
>
```
