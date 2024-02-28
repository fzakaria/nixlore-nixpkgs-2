From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Wed, 28 Feb 2024 04:02:32 +0000
Message-ID: <254790.c1968175506@nixpkgs.nixlore.dev>
In-Reply-To: <254790@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#issuecomment-1968175506
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> talked with @roberth about it and he said upstreaming it should be fine.

I do still feel that way, although I have underestimated the difficulty of getting this one right.

I don't really know what level of "right" we should go for, so I'll just share my thoughts. Maybe I should just encourage you to implement the previously suggested reviewed instead, but...

It'd be a lot easier if we could improve the `optionType` interface to allow `submodule` to be factored into a `lib.fix`-like type constructor (tying the `config`, not the type itself) and a non-recursive module type (perhaps `record` or `extensibleRecord`, considering `options` support etc). I've played around with the idea in https://github.com/NixOS/nixpkgs/pull/257511, but didn't get around to the changes required to the `optionType` interface (see the first item under Observations in that PR description).

Now this approach is a lot to ask, and still has development risk, so I'm a little unsure whether to recommend taking some steps back like that, or continue to fix individual issues in the current implementation.

I suppose another approach is to give up on `submodule` compatibility, and make it more like `taggedRecord = x: (types.switchByTypeAttr (mapAttrs types.record x))`, so that you'd end up writing
```nix
type = taggedRecord {
  bike = { handlebars = mkOption { ... }; };
  car = { motor = mkOption { ... }; };
}
```

This would mean giving up on the ability to use `imports`, in those nested types (like the `bike` record). Not sure if reusing `mkOption` is a good idea; maybe that should then be `mkField` with fewer features.

It's not very harmonious with the existing idioms at all that way, but maybe that's ok?
