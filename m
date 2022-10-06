From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toxiproxy: fix darwin build
Date: Thu, 06 Oct 2022 11:07:28 +0000
Message-ID: <194659.c1269824618@nixpkgs.nixlore.dev>
In-Reply-To: <194659@nixpkgs.nixlore.dev>
References: <194659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194659#issuecomment-1269824618
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir Oh oops, I forgot to mark I built this in a sandboxed environment. Here's the failure in hydra right now: https://hydra.nixos.org/build/193088034/nixlog/1.

```
=== RUN   TestLatencyToxicCloseRace
    latency_test.go:170: Unable to dial TCP server dial tcp 127.0.0.1:49838: connect: operation timed out
--- FAIL: TestLatencyToxicCloseRace (26.09s)
```

It's probably passing for you locally if you don't have the sandbox enabled.
