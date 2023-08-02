From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Wed, 02 Aug 2023 20:18:57 +0000
Message-ID: <245322.c1662914090@nixpkgs.nixlore.dev>
In-Reply-To: <245322@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#issuecomment-1662914090
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest eval report, at 4141be0.  It's basically neutral; a mixed bag of under-5% changes (about half faster, half slower).  The only thing that stands out is the +12% on `nrLookups`, but attrset lookups are fast and allocate no memory -- this metric is far less important than most of the others.

That `list-concats` metric is bogus; Nix has a fast-path for `x++[]` and `[]++x`:

https://github.com/NixOS/nix/blob/3723363697b3908a2f58dce3e706783b1c783414/src/libexpr/eval.cc#L1888-L1898

But the `nrListConcat` counter gets incremented even if you hit the fast-path:

https://github.com/NixOS/nix/blob/3723363697b3908a2f58dce3e706783b1c783414/src/libexpr/eval.cc#L1884

The far more important metric is `nrListElems`, which this PR actually *improves* by ~3%.

![eval-report](https://github.com/NixOS/nixpkgs/assets/54836058/e38a5c67-631e-445d-aa7c-b98590206a9e)
