From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Tue, 22 Aug 2023 10:24:23 +0000
Message-ID: <250416.c1687918211@nixpkgs.nixlore.dev>
In-Reply-To: <250416@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#issuecomment-1687918211
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have figured it out? I can create a scope using builtins tools only via `makeScopeWithSplicing'` and `generateSplicesForMkScope "texlive"`. It seems to work as we want, because `generateSplicesForMkScope` recurses into attribute sets, so it reaches into `bin.core` as well. Then one needs to sprinkle `self` all over the place, and trust that `overrideScope` is doing its intended job, i.e. it applies the overrides to the splices.

*Except* that`generateSplicesForMkScope` does *not* traverse lists, so our dear `{ pkgs = [ ... ]; }` gets in the way. *Again*. But if we expose the packages as multi-output-like sets under `texlive.pkgs`, and make `{ pkgs = [ ... ]; }` a compatibility shim, we should be fine in theory?

Give me a moment to complete the multi-output, then I'll rebase this PR, and we'll compare against your reference implementation.
