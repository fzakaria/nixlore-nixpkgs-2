From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Mon, 15 Jun 2026 15:49:38 +0000
Message-ID: <205690.c4709718884@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4709718884
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting stats!

> ```nix
> {
>   __structuredAttrs = {
>     false = 95550;
>     true = 11792;
>     unset = 154;
>   };
>   strictDeps = {
>     false = 65849;
>     true = 41493;
>     unset = 154;
>   };
> }
> ```

What are the `unset` packages? Is there any commonality between them?
 
> So we're ~10.9854% of the way there with `__structuredAttrs` and ~38.655% with `scrictDeps`.

I think that many more packages (50%+) must be ready for `__structuredAttrs` by now (many common issues such as env variables and whitespace in flag arrays have been mostly cleaned up, and also many simple packages are not really affected at all), so maybe the time has come to look at some higher-level toggles rather than enabling it manually for various packages (e.g. switching over language-based builders).

Speaking of language-based builders: it would be great if someone could take a look at an alternative to https://github.com/NixOS/nixpkgs/pull/502579 (which worked for my testing but it's too hacky/opinionated). The Haskell package set is quite big and important and getting it ready for `__structuredAttrs` (not necessarily enabling it) would clear another big blocker. I don't think I'll have time for another attempt in the near future myself. And for reference, `strictDeps` is being worked on in https://github.com/NixOS/nixpkgs/pull/511229 .
