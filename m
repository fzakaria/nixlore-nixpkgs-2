From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Tue, 21 Nov 2023 14:49:43 +0000
Message-ID: <214021.rc1400717262@nixpkgs.nixlore.dev>
In-Reply-To: <214021.rc1394796478@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev> <214021.rc1394796478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1400717262
X-GitHub-Login: infinisil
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

Not directly comparable with different numbers, but

| implementation\count | 90_000 | 8_000_000 |
| --- | --- | --- |
| `map . filter . imap0 ` | 4.9ms (40.4MB) | 4328.8ms (3.58GB) |
| index-based | 5.9ms (44.7MB) | (stack overflow) |
| @thufschmitt's | 4.2ms (30.3MB) | 3240.2ms (2.69GB) |

The last one is a faster version that @thufschmitt came up with on the spot!

```nix
pred: lst:
map (idx: elemAt lst idx) (
  filter (idx: pred idx (elemAt lst idx)) (
    genList (x: x) (length lst)
  )
)
```
