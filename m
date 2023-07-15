From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Sat, 15 Jul 2023 20:53:03 +0000
Message-ID: <243520.rc1264559789@nixpkgs.nixlore.dev>
In-Reply-To: <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev> <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#discussion_r1264559789
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -637,6 +637,76 @@ rec {
> [...]
> +          - result - 1
> +        else
> +          # We reached the end of the shorter list, indicating that all elements matched the longer one
> +          result;
> +    in
> +    list1: list2:
> +    if length list1 < length list2 then
> +      shorterFirst list1 list2

```suggestion
      commonPrefixLength' list1 list2
```

The other name doesn't really say what it's about.
