From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Thu, 14 Sep 2023 22:13:56 +0000
Message-ID: <255025.c1720223909@nixpkgs.nixlore.dev>
In-Reply-To: <255025@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#issuecomment-1720223909
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @fricklerhandwerk Thanks! I applied the suggestions

Good catch on the stack overflow potential @roberth, indeed it does stack overflow with many files! I fixed that now and included a test case with `ulimit -s 100` that would break if `unions` was implemented recursively.

I also added a benchmark for `unions` and discovered that it can be sped up by a factor of 12! (The benchmark now also measures time)

I also opened two nixdoc issues:
- https://github.com/nix-community/nixdoc/issues/75
- https://github.com/nix-community/nixdoc/issues/76
