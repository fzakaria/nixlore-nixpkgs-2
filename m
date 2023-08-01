From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-tss: fix build on nix 2.3
Date: Tue, 01 Aug 2023 20:26:41 +0000
Message-ID: <246547.c1661039896@nixpkgs.nixlore.dev>
In-Reply-To: <246547@nixpkgs.nixlore.dev>
References: <246547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246547#issuecomment-1661039896
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just that almost everyone uses the binary cache and I don't.
If you do use the cache, then you won't notice this.

You can do

```
nix shell -f . nix_2_3
$ nix-store --option substitute false --realise --check $(nix-instantiate . -A tpm2-tss)
```

(as root, must not talk to the daemon) on master to see the problem.
