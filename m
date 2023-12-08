From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Fri, 08 Dec 2023 12:06:44 +0000
Message-ID: <214021.rc1420348843@nixpkgs.nixlore.dev>
In-Reply-To: <214021.rc1394796478@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev> <214021.rc1394796478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1420348843
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -164,6 +164,53 @@ rec {
> [...]
> +      # The length of output
> +      outputLength = count id includeList;
> +
> +      # Return the next included input index that's equal to or larger to the
> +      # given starting index
> +      nextIncludedInputIndex = i:
> +        if elemAt includeList i then i
> +        else nextIncludedInputIndex (i + 1);

Looking at that more optimized implementation, I'd be inclined to offer an `ifilterMap0` of
```nix
pred: f: lst:
map (idx: f idx (elemAt lst idx)) (
  filter (idx: pred idx (elemAt lst idx)) (
    genList (idx: idx) (length lst)
  )
)
```
that allows avoiding the cost of an extra map (i.e. an extra iteration) over large lists. (I don't know whether `pred` or `f` should be the first argument here.) From there, `ifilter0` is:
```nix
pred: ifilterMap0 pred (idx: elem: elem)
```

If we were feeling spicy, `ifilterMap0` would be the partner of `iconcatMap0`:
```nix
f: lst:
concatMap (idx: f idx (elemAt lst idx)) (
  genList (idx: idx) (length lst)
)
```
A less efficient `ifilterMap0` would then be:
```nix
f: pred: iconcatMap0 (idx: elem:
  if pred idx elem then [ (f idx elem) ] else [ ]
)
```

Though, to risk this tangent a bit further, `iconcatMap0` could also be
```nix
f: lst:
concat (
  genList (idx: f idx (elemAt lst idx)) (length lst)
)
```
due to the nature of `genList`. That definition is equivalent to
```nix
f: lst:
concat (imap0 f lst))
```
and this overall leaves be feeling a little strange about the `ifilterMap0` implementation. I believe that we're stuck with explicit `genList` there due to the cheaper cost of `filter` compared to `concat` / `concatMap` over lists of either empty or singleton lists, but I haven't benched any of this.
