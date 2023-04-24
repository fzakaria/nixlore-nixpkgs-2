From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-derivation.nix: warn that meta.available is deprecated
Date: Mon, 24 Apr 2023 00:43:33 +0000
Message-ID: <227342.c1519223989@nixpkgs.nixlore.dev>
In-Reply-To: <227342@nixpkgs.nixlore.dev>
References: <227342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227342#issuecomment-1519223989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you figure out why ofborg and Hydra evaluate `meta.available`?

I think it's this line in `hydraJob`:

https://github.com/NixOS/nixpkgs/blob/b75b059c747da4e2cd213c23895f49db94b57290/lib/customisation.nix#L263

Another alternative that I came up with after writing this would be for `checkMeta` to `abort` instead of `throw` when it encounters something forbidden by `NIXPKGS_ALLOW_*`.  This ensures that `NIXPKGS_ALLOW_*` can prevent eval from succeeding but can't affect the result of a successful eval (because you can't "catch" an `abort` using `tryEval`).
