From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: mark broken for MIPS64 with unspecified ABI
Date: Wed, 14 Jun 2023 16:48:06 +0000
Message-ID: <237780.c1591640179@nixpkgs.nixlore.dev>
In-Reply-To: <237780@nixpkgs.nixlore.dev>
References: <237780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237780#issuecomment-1591640179
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know by chance if it was explicitly fixed in newer gcc versions?

I don't.  I suppose I could possibly bisect and find out, but I don't know how bisectable GCC is.

> My worry is that nixpkgs might not build correctly gcc versions different from the default attribute (and thus update to gcc-13 might expose the same failure).

I don't undersand what you mean here.  I tested all other GCC versions for the same MIPS doubles, and I regularly test builds for all other Linux architectures in `lib.systems.doubles`.

> While at it: which attribute do you build (if we have one in `nixpkgs`)? Looking at `lib/examples` all `mips64*` ones have `gnuabi*` suffix.

```ShellSession
nix-build -A buildPackages.gcc12 --argstr crossSystem mips64-linux
```
