From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Allow submodules to use custom `lib`/`evalModules`
Date: Mon, 28 Sep 2020 00:46:38 +0000
Message-ID: <98952.c699713973@nixpkgs.nixlore.dev>
In-Reply-To: <98952@nixpkgs.nixlore.dev>
References: <98952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98952#issuecomment-699713973
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I see what you mean. I think we can organize the problem like this:
1. Reliance on `evalModule`s input API, which is:
  a. Trivial arguments `specialArgs`, `args` and `prefix`
  b. The `modules` argument, which needs to contain compatible modules
2. Reliance on `evalModule`'s output API, which is:
  a. `.config` exists
  b. `.options` is an nested attribute set of options, suitable for doc generation with `lib.optionAttrSetToDocList`, which relies on some option properties like `.loc`, `.description`, etc.

My opinions:
- 1.a This is probably fine, those args won't be removed
- 1.b Could be problematic with e.g. `{ lib }: { some.submodule.value = lib.mkDefault true; }`, since the submodule receives a `mkDefault` constructed with the `lib` from the parent module evaluation.
- 2.a Not problematic. The value can be arbitrary, there's no API about it
- 2.b This could be very problematic. We could "fix" this by just not exposing any sub options if `evalModules` is set
- In addition, future versions of `submoduleWith` might want to rely on more of `evalModule`'s API

So in conclusion: it's not ideal.
