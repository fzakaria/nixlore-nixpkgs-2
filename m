From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Tue, 05 Mar 2024 18:39:47 +0000
Message-ID: <158781.rc1513326750@nixpkgs.nixlore.dev>
In-Reply-To: <158781.patch.0067cf4fc2ff@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev> <158781.patch.0067cf4fc2ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#discussion_r1513326750
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -110,4 +110,94 @@ rec {
> [...]
> +
> +          public = {
> +            # ... returned attributes for r, in terms of `final` ...
> +            inherit extend; # optional, don't invoke too often; see below
> +          };
> +        })
> +
> +        s = r.extend (final: previous: {

```suggestion
        s = r.extend (this: old: {
```

I like this as a convention because it has a mnemonic: the reverse, "old this" can only be a description of one of the parameters and is therefore the wrong order.

We should probably not reuse names of overlays, so that overlays and `encapsulate` can be used together more easily. (For instance using an `haskellPackages` overlay inside a Nixpkgs overlay is quite common, and awkward.)
- `self: super:`: overlays
- `final: prev:`: Nixpkgs overlays
- `finalAttrs: prevAttrs:`: overrideAttrs
- `this: old:`: Things with overlay-like overriding and encapsulation.
