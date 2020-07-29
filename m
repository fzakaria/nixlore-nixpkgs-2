From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_stdenv.mkDerivation:_Support_argument_being_a_f?= =?utf-8?q?ixed-point_function_(self:_{_=E2=80=A6_})_instead_of_rec_{_?= =?utf-8?q?=E2=80=A6_}?=
Date: Wed, 29 Jul 2020 22:54:22 +0000
Message-ID: <94198.c665971322@nixpkgs.nixlore.dev>
In-Reply-To: <94198@nixpkgs.nixlore.dev>
References: <94198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94198#issuecomment-665971322
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My other thought is that overriding derivations is still annoying when dealing with fetchers. It might be nice to introduce something like `lib.recursiveUpdateDrvs` that works kind of like `lib.recursiveUpdate` by merging attrsets, except if it finds a derivation on the lhs and an attrset on the rhs it would call `overrideAttrs` on it (to be specific, if the lhs is a derivation with an `overrideAttrs` attr and the rhs is a non-derivation attrset). This way I could write

```nix
lib.recursiveUpdateDrvs hello {
  version = "2.9";
  src.outputHash = "…";
}
```

and it would evaluate to

```nix
hello.overrideAttrs (super: {
  version = "2.9";
  src = super.src.overrideAttrs (_: {
    outputHash = "…";
  });
})
```

This is less obviously helpful with the current state of nixpkgs, because `src` generally needs to be replaced rather than merely overridden (due to the inability to change the arguments passed to fetchers).
