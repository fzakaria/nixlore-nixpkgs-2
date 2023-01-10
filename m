From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Tue, 10 Jan 2023 03:37:50 +0000
Message-ID: <208747.c1376684944@nixpkgs.nixlore.dev>
In-Reply-To: <208747@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#issuecomment-1376684944
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The type system for libconfig includes types not expressible directly in nix (or json). [Lists](https://hyperrealm.github.io/libconfig/libconfig_manual.html#Lists) and [Arrays](https://hyperrealm.github.io/libconfig/libconfig_manual.html#Arrays) can't be unambiguously selected given a nix list. (a List is close to a nix list, an Array must contain only scalars of the same type). It's unclear if there are consumers of libconfig files that would need to care about a Group vs Array vs List. 

In this PR I poked your patch [a bit more](https://github.com/NixOS/nixpkgs/pull/208747/files#diff-56d5f4426e78a9b4d1d89abbfe85a6196ea411b7eaddfc51a677e1e4e55c1e91R421) to get the behavior closer to what we want. (though I don't remember the specifics very confidently ATM) and perfection is the enemy of good. (no `toLibconfig` currently!)

> Expressible numbers include `0x123`, `-1`, `+1.0`, or `5L`. Octal and positive/negative I don't think are expressible. Long values might be? 

deferring on @roberth's thread →

> [Include directives](https://hyperrealm.github.io/libconfig/libconfig_manual.html#Include-Directives) are also awkward to encode.

Yes and although I'm not sure if these should block this PR I think `"@include" = ` keys as (also similarly discussed in [the previous thread (@#167388)](https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933731656)) are at least partially no go due to the awkward merging config value merging: Two includes? Maybe. `"foo.list"` and `"foo.array"`? Definitely not.

> 
> For logiops in particular the usually documented config style includes references to octal number values. Ideally experimenting with packages in [NixOS] doesn't also come with experimenting with translating config examples.
>

This is kind of a wider "found problem" with RFC 42 and I have ran into it before but it's usually been resolved quickly by opening the docs and looking at the example or defaults. (see [@#167388](https://github.com/NixOS/nixpkgs/pull/167388/files#diff-4901e9f55360e41708b8b543b7f76794f951ce45d443d1fbf4b405603f5f8a21R23))

> With that context I have trouble interpreting the intention of [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). Something like `toLibConfig` would require documenting the above mismatch everywhere it's used and generally adding `.file` inputs as an escape hatch. That sort of approach generates documentation issues. Is there a good way to handle this in Nixpkgs? Examples where nix config and file inputs are mixed perhaps?

RFC42 is already [widely deployed](https://github.com/NixOS/nixpkgs/pulls?q=rfc42) (search has [51](https://github.com/NixOS/nixpkgs/pulls?q=rfc42+is%3Amerged) merged results) and with [all](https://github.com/ckiee/nixfiles/tree/3f41c82f2776f9720e52e439bf65a9a06029916f/modules/) of [the things](https://github.com/ckiee/nixfiles/tree/3f41c82f2776f9720e52e439bf65a9a06029916f/modules/services/) I've tried so far this hasn't been that much of a problem? `libconfig` isn't too complicated a format considering #192285 `akkoma: init at 3.5.0` was recently merged using [this `elixrConf` voodoo](https://github.com/ckiee/nixpkgs/blob/fb8147aea4831984da70c8e26b2097022f9bee24/pkgs/pkgs-lib/formats.nix#L223).

I'm pretty sure neither of us are calibrated *just* right, but after all of the nixpkgs NixOS modules I've consumed I have yet to touch `environment.etc` in my own config, which is always there along with `mkForce`.
