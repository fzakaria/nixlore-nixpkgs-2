From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: add libyuv as dependencies
Date: Mon, 17 Oct 2022 02:39:54 +0000
Message-ID: <196268.c1280197694@nixpkgs.nixlore.dev>
In-Reply-To: <196268@nixpkgs.nixlore.dev>
References: <196268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196268#issuecomment-1280197694
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why?
> 
> Some optimization could be done when libyuv is enabled, applications use libavif could potentially benefit from that. See [AOMediaCodec/libavif#441](https://github.com/AOMediaCodec/libavif/issues/441)
> 
> A trivial benchmark:
> 
> * without libyuv
> 
> ```
> $ hyperfine --warmup 8 'avifdec pic.avif /tmp/pic.png'
> Benchmark 1: avifdec pic.avif /tmp/pic.png
>   Time (mean ± σ):     672.7 ms ±   4.2 ms    [User: 664.9 ms, System: 6.8 ms]
>   Range (min … max):   667.7 ms … 683.6 ms    10 runs
> ```
> 
> * with libyuv
> 
> ```
> $ hyperfine --warmup 8 './result/bin/avifdec pic.avif /tmp/pic.png'
> Benchmark 1: ./result/bin/avifdec pic.avif /tmp/pic.png
>   Time (mean ± σ):     553.6 ms ±   1.8 ms    [User: 545.6 ms, System: 7.7 ms]
>   Range (min … max):   551.8 ms … 558.0 ms    10 runs
> ```

That would be nice to have in the commit msg
