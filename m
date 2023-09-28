From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: lib.trivial.withAttrRemainder: Ergonomic pattern matching on attribute sets
Date: Thu, 28 Sep 2023 18:25:05 +0000
Message-ID: <257763.c1739811496@nixpkgs.nixlore.dev>
In-Reply-To: <257763@nixpkgs.nixlore.dev>
References: <257763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257763#issuecomment-1739811496
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I would certainly agree that *some* of the places using this pattern are running into a data modeling problem, but I don't know if it's correct to say *all* use cases are a data modeling problem.

One example might be using records for configuring a multi-component system. As the caller, I don't want to know how the system is composed internally, so it's better if the system exposes configuration as a single record of attributes for me. Internally, it can pass the configuration into sub-components which peel off the sections they care about and pass the rest to lower components. I don't think the solution there should be to expose each subcomponent's configuration as a separate top-level namespace that must be configured. That would leak too much internal structure to the caller and also work poorly when the same configuration needs to be shared between internal pieces.

To your point about data modeling, though, Nixpkgs is, in general, pretty bad about this. E.g. the fact that `python3Packages.callPackages` passes top-level names directly to the function is quite bad IMO. Unless we plan to solve big issues like that (I'd be all for it), I don't see this pattern dying any time soon.

In terms of the *theory*, this function is simply exposing a way to treat records as row types. If we think of attribute sets as *records* (not dictionaries) then `//` is the operator that combines two rows, but there is no operator to reverse that. This is that operator. Of course, having built-in syntax for it would far superior than this implementation. The syntax for such a built-in feature might look like `{ a, b, ...@more }: <body>`, where we can bind to the ellipsis directly.
