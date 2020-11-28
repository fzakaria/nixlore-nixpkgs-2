From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions to replace grahamofborg-eval
Date: Sat, 28 Nov 2020 15:41:29 +0000
Message-ID: <99722.c735246396@nixpkgs.nixlore.dev>
In-Reply-To: <99722@nixpkgs.nixlore.dev>
References: <99722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99722#issuecomment-735246396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at those graphs evaluations can take 15GB, while github actions runners have 7GB of memory.
> 
> I see a couple of ways out though:
> 
>     * we could use swap since it's SSD
> 
>     * it's on github roadmap to be able to pick machine size
> 
>     * we could evaluate parts of nixpkgs/NixOS in different jobs

It might be possible to evaluate different prefix ranges on different nodes. I evaluated this option with `nixpkgs-review`. You need evaluate significantly less than half of all packages so to reduce the memory usage half.
