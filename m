From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable parallel builds by default (at least `enableParallelBuilding = true`)
Date: Sat, 05 Feb 2022 18:19:50 +0000
Message-ID: <142338.c1030673901@nixpkgs.nixlore.dev>
In-Reply-To: <142338@nixpkgs.nixlore.dev>
References: <142338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142338#issuecomment-1030673901
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one of the problems behind this is finding a way to correctly capture knowledge about the package. Something like a trinary here would be very useful:

```
parallelBuilds = unknown | known-bad | known-good;
```

This records a fact about the software being built, and is less about the policy of how to build it.

I wonder if we could use/abuse the `meta` type checking: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/check-meta.nix to validate ternary status, assume it being undefined / null means "unknown", and then derive "enableParallelBuilding" from that.

To be clear, I am then in _favor_ of setting it to be enabled by default.

cc @7c6f434c @roberth
