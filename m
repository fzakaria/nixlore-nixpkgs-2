From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: add libyuv as dependencies
Date: Mon, 17 Oct 2022 00:38:11 +0000
Message-ID: <196268.c1280112585@nixpkgs.nixlore.dev>
In-Reply-To: <196268@nixpkgs.nixlore.dev>
References: <196268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196268#issuecomment-1280112585
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why?

Some optimization could be done when libyuv is enabled, applications use libavif could potentially benefit from that. See https://github.com/AOMediaCodec/libavif/issues/441

A trivial benchmark:

- without libyuv
```
$ hyperfine --warmup 8 'avifdec pic.avif /tmp/pic.png'
Benchmark 1: avifdec pic.avif /tmp/pic.png
  Time (mean ± σ):     672.7 ms ±   4.2 ms    [User: 664.9 ms, System: 6.8 ms]
  Range (min … max):   667.7 ms … 683.6 ms    10 runs
```

- with libyuv
```
$ hyperfine --warmup 8 './result/bin/avifdec pic.avif /tmp/pic.png'
Benchmark 1: ./result/bin/avifdec pic.avif /tmp/pic.png
  Time (mean ± σ):     553.6 ms ±   1.8 ms    [User: 545.6 ms, System: 7.7 ms]
  Range (min … max):   551.8 ms … 558.0 ms    10 runs
```
