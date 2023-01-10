From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Tue, 10 Jan 2023 01:19:10 +0000
Message-ID: <208747.c1376588941@nixpkgs.nixlore.dev>
In-Reply-To: <208747@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#issuecomment-1376588941
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The type system for libconfig includes types not expressible directly in nix (or json). [Lists](https://hyperrealm.github.io/libconfig/libconfig_manual.html#Lists) and [Arrays](https://hyperrealm.github.io/libconfig/libconfig_manual.html#Arrays) can't be unambiguously selected given a nix list. (a List is close to a nix list, an Array must contain only scalars of the same type). It's unclear if there are consumers of libconfig files that would need to care about a Group vs Array vs List. Expressible numbers include `0x123`, `-1`, `+1.0`, or `5L`. Octal and positive/negative I don't think are expressible. Long values might be? [Include directives](https://hyperrealm.github.io/libconfig/libconfig_manual.html#Include-Directives) are also awkward to encode. 

For logiops in particular the usually documented config style includes references to octal number values. Ideally experimenting with packages in Nixos doesn't also come with experimenting with translating config examples. 

With that context I have trouble interpreting the intention of [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). Something like `toLibConfig` would require documenting the above mismatch everywhere it's used and generally adding `.file` inputs as an escape hatch. That sort of approach generates documentation issues. Is there a good way to handle this in Nixpkgs? Examples where nix config and file inputs are mixed perhaps?
