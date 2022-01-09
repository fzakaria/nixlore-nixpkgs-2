From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add new assert function: assertSubListOf
Date: Sun, 09 Jan 2022 19:17:07 +0000
Message-ID: <153740.c1008357796@nixpkgs.nixlore.dev>
In-Reply-To: <153740@nixpkgs.nixlore.dev>
References: <153740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153740#issuecomment-1008357796
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to have the function checkSubList in lib. Is that ok?

Yes, it is.

> Is there a better name for it?

Let me think out loud.

Sublist doesn't seem like a well-defined concept. Does the order matter? Presumably yes, because otherwise it'd be a set, however those don't exist as a data structure in the Nix language and not even as a `lib.types` type in Nixpkgs. 
They should exist though, because lists are a pervasive but small problem in the module system, as they tend to leak the `imports` order.

We also have `lib.types.*.check` which returns a boolean, so no exception and no message.

Ideally the functionality in your function would be available there as well.

You as the caller could then write `checkType "${pname}: color variants" (types.listOf (types.enum ["standard" "light" "dark"])) colorVariants`, which sidesteps a whole lot of names.

I think the common denominator function for type checking is from anything to `nullOr str` where `null` represents "valid" and a string is an error message. Should be a matter of adding that as an alternative to `check` in `lib/types.nix`, but that's still quite some work. Doing so we can improve the other error messages as well.

I've written #154178 for this idea.

Meanwhile, not that much inspiration for a better name. Maybe `checkListOfEnum`, to stick a bit closer to the `lib.types` names.

> indent

It looks good to me.
