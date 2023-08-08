From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Tue, 08 Aug 2023 18:54:50 +0000
Message-ID: <247527.c1670131661@nixpkgs.nixlore.dev>
In-Reply-To: <247527@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#issuecomment-1670131661
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so, apparently OfBorg's `gc-heapSize` in evaluation result is just very noisy. Applying 9437e4da350a43ff94c3dd06fdf2d20683dd2581, which is basically a noop (since the condition is never `true`), improved everything, except `gc-heapSize`, which got worse. It is also noisy on my machine, but not that noisy. But I'm not evaluating everything, my evaluations usually take 14GiB of RAM, OfBorg's ~41GiB. So, it makes sense it's about 4x as noisy.

Compare:
https://github.com/NixOS/nixpkgs/runs/15715151966
https://github.com/NixOS/nixpkgs/runs/15717732275

So, this is done, I think.
