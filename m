From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Sat, 15 Jul 2023 20:46:16 +0000
Message-ID: <243520.rc1264557704@nixpkgs.nixlore.dev>
In-Reply-To: <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev> <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#discussion_r1264557704
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -637,6 +637,76 @@ rec {
> [...]
> +        shorter: longer:
> +        let
> +          # We fold over the shorter list, no need to check elements of the
> +          # longer list that couldn't be matched by the shorter one
> +
> +          # index invariant:
> +          # - if index < 0 then (- index - 1) is the first index that differs between the two lists
> +          # - if index >= 0 then all elements below that index match and s == elemAt shorter index

```suggestion
          # - if index >= 0 then all elements below that index match and `s == elemAt shorter index` holds
```

That was hard to parse otherwise
