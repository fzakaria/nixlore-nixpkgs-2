From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Thu, 12 Nov 2020 14:52:19 +0000
Message-ID: <101786.c726126276@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#issuecomment-726126276
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've applied the changes mentioned in the review and also implemented upstream llvm builds, nixpkgs-review builds everything without issues (excluding dev, as it's marked as broken).

Benchmark results look better now, [Speedometer](https://browserbench.org/Speedometer2.0/) improved by ~5%, [MS Chalkboard](https://testdrive-archive.azurewebsites.net/Performance/Chalkboard/Default.html) by ~6%, [Octane 2](https://chromium.github.io/octane/) and [Kraken](https://krakenbenchmark.mozilla.org/) by ~0.6%.

I am just not sure how to best handle the upstream llvm builds, I have a few questions (ping @primeos﻿):
1. Should I create a completely new directory in llvmPackages for chromium builds?
With that solution we could remove multiple `if`/`else` statements and simplify the expression, but it'd cause lots of code duplication and the `buildOverride` argument might also be useful for other tools like `rocm`.
2. Should I move the llvm expressions to `llvm/12` instead, or should we wait for it's release first?
