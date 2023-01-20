From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extender available on self-references
Date: Fri, 20 Jan 2023 00:08:12 +0000
Message-ID: <210976.c1397765566@nixpkgs.nixlore.dev>
In-Reply-To: <210976@nixpkgs.nixlore.dev>
References: <210976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210976#issuecomment-1397765566
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The evaluator report is a bit worrying though. +6.20% in cpu time?

This happens every now and then. 40%? No problem.
It is hard to kill performance without also killing the memory stats.

Those are quite interesting actually.

~50 invocations of extend

```
nix-repl> 861199 / 50                                
17223

nix-repl> lib.length (lib.attrNames haskellPackages)
17212
```

Coincidence? Yes, but also no.

Anyway, the numbers are in the ballpark.
