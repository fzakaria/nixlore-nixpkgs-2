From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules: simplify overriding
Date: Wed, 04 May 2022 22:43:52 +0000
Message-ID: <171586.c1118001525@nixpkgs.nixlore.dev>
In-Reply-To: <171586@nixpkgs.nixlore.dev>
References: <171586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171586#issuecomment-1118001525
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I understand why only some of these are `final`/`finalAttrs` but not others?

Great question!

If an attribute is derived from another attribute (that could come from a `rec`, for instance), it should now depend on `finalAttrs`. If its value comes from somewhere else, such as an argument, it should not.

Some attributes, like `vendorSha256`, are only used by the `go-modules` derivation, but need to be set on the `package` derivation so that they can be overridden. These are then accessed by `go-modules` under `finalAttrs` since they now depend on those attributes from the `package`'s derivation.

I hope this makes sense!
