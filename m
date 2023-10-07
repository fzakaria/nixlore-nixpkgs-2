From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Sat, 07 Oct 2023 14:39:19 +0000
Message-ID: <258834.c1751728441@nixpkgs.nixlore.dev>
In-Reply-To: <258834@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#issuecomment-1751728441
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These char -> int attribute sets should not be exposed in the interface, it's an implementation detail.
> 
> There's also already `lib.toHexString` and `lib.toBaseDigits` which this PR should unify with.
> 
> I also think it should be called `lib.intRepresentations` or so, "bit" would only match for binary.

I changed the implementation of toHexString to use `intRepresentations` and added the possibility for one to only pass the name of the base instead of the mapping.

I also refactored the mapping logic to be a list and when parsing it also builds a lookup table that makes that attrset so lookups are faster and it's harder to provide invalid inputs.

I am not sure if I should keep that lookup table function there or move somewhere else tho.
