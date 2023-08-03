From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Thu, 03 Aug 2023 16:09:03 +0000
Message-ID: <246939.c1664258785@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#issuecomment-1664258785
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does this bring over `enum` + `apply`?

Type composition.

However, this can also be achieved with `coercedTo`, with the additional benefit that you get a better type description that's correct for the option _value_ as read from `config`.
There's a difference though when it comes to `enum` values that already have the "output type", and it allows the output type to be used directly in definitions. Arguably this is unlikely to be much of a problem considering that the proposed `enumMap` already hides the definition value.
Recognizing this difference I guess `enumMap` could be improved by having the module author specify the output type.

I do feel ambivalent about this new type though, because data hiding is generally not something we do in usages of the module system, as that would make it hard to combine high level statements and "low level" tweaks in the same configuration system.
