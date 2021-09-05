From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Sun, 05 Sep 2021 21:50:17 +0000
Message-ID: <135840.c913233229@nixpkgs.nixlore.dev>
In-Reply-To: <135840@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840#issuecomment-913233229
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `toHexString` is worth to implement as a native C++.

Nixpkgs/NixOS make very few calls, <~100, so I don't think so. If you have a relevant use case, it can be discussed.

> Or, better, `sprintf` as native and `toHexString = builtins.sprintf "%X";`

We can already concatenate and format in Nix. We can not reuse libc `sprintf`, because those aren't rigorously standardized, killing any hopes for reproducibility, we don't have a good way to pass variadic arguments anyway and the name is awful: it does not print nor does it sprint. It also does not follow the camelCase naming convention we usually maintain for builtins.
