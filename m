From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Wed, 02 Mar 2022 09:31:25 +0000
Message-ID: <161158.rc817505267@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc816846232@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc816846232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r817505267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -17,6 +17,11 @@ rec {
>      isAarch32      = { cpu = { family = "arm"; bits = 32; }; };
>      isAarch64      = { cpu = { family = "arm"; bits = 64; }; };
>      isMips         = { cpu = { family = "mips"; }; };
> +    isMips32       = { cpu = { family = "mips"; bits = 32; }; };
> +    isMips64       = { cpu = { family = "mips"; bits = 64; }; };
> +    isMips64n32    = { cpu = { family = "mips"; }; abi = { abi = "n32"; }; };
> +    isMips64n64    =[{ cpu = { family = "mips"; }; abi = { abi = "64";  };  }
> +                     { cpu = { family = "mips"; bits = 64; }; abi = { name = "musl";  };  } ];

So, the values in that attrset are defined to be sum-of-products patterns.  In other words, a platform is considered to be "Mips64n64" if it matches *any* of the patterns in the two-element list spanning lines 23-24, and it matches an element of the list if it matches *all* of the key-value pairs in that element.

The pattern on line 23 matches mips64[el]-\*-gnuabi64; the pattern on line 24 matches mips64[el]-\*-muslabi64.

Yeah, it's super-confusing.  But we do in fact need both of those lines, otherwise stuff like "lib.optionals stdenv.hostPlatform.isMips64n64" won't trigger for pkgsStatic.  The immediately-tangible use case is cross-compiling nix, which requires cross-compiling boost, which requires #161162, which uses `isMips64n64` [here](https://github.com/NixOS/nixpkgs/pull/161162/files#diff-2828f66a476875b1160e3c241960db085c2a3933211cc187bcd1fb456fb95e7fR102) so boost can pick the correct ABI-specific assembler file for saving/restoring thread contexts.  That assembler file works for both gnuabi64 and muslabi64, but does not work for {gnu|musl}abi{32|n32}.  Being able to cross-compile a *static* nix binary is really nice for bootstrapping a machine.

The stuff in lib/systems/ is impressively cool, but could use a whole lot more explanatory commenting.  I should probably submit a PR to add comments while it's still fresh in my mind (had to reverse-engineer a fair bit of it).

Also it might soon be time to break some of the large attrsets in lib/systems out into separate directories/nixfiles.  I get merge conflicts from files in this directory when rebasing quite often.
