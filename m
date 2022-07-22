From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: add `number`
Date: Fri, 22 Jul 2022 13:01:54 +0000
Message-ID: <181834.c1192550283@nixpkgs.nixlore.dev>
In-Reply-To: <181834@nixpkgs.nixlore.dev>
References: <181834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181834#issuecomment-1192550283
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How about just using `number = either int float`?
> 
> This has ever so slightly different semantics: `mkMerge [ 1 1.0 ]` would fail with `either int float`, but succeed with the current thing.
> 
> I think we want it to succeed?

In JSON these would be different, but in JavaScript they wouldn't.

I think for a `type` that normally preserves the float/int runtime type, it would be surprising for it to ignore that runtime type and make an arbitrary choice.

Comparing floats is a bad idea in the first place, so perhaps we should disallow the merging of float definitions. We might allow ints to be compared, but a partial equivalence relation is perhaps even more surprising than no equivalence at all.
