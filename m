From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attrsets: clarify that mapAttrs maps over *leaf* attrs
Date: Wed, 25 Jan 2023 09:18:04 +0000
Message-ID: <212189.c1403306416@nixpkgs.nixlore.dev>
In-Reply-To: <212189@nixpkgs.nixlore.dev>
References: <212189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212189#issuecomment-1403306416
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's correct. It may have to do with the lack of static or nominal types, which means that we can't consistently distinguish between an attrset that's part of a tree structure and an attrset that represents something else. We do have those predicate functions (`Attrs -> Bool`, `List String -> Attrs -> Bool`) for that, but they add a lot of noise. At that point you might as well write the algorithm yourself, with a more easily understandable end result without the indirection.

> Everybody who needs it seems to write their own recursion.

In a language like Haskell, recursion schemes are kind of nice, but Nix is a different language, where different things are useful, and different things are idiomatic.

You could write a library that represents trees in a safe way, supporting a nice function like `foldTree :: (AttrSet a -> a) -> Tree -> a` which can hold any type `a` safely without a predicate function, but I think users wouldn't like the `Tree` representation.
