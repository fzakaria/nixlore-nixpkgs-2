From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.ifilter0: init
Date: Wed, 15 Nov 2023 20:54:22 +0000
Message-ID: <214021.rc1394788355@nixpkgs.nixlore.dev>
In-Reply-To: <214021.patch.6861ef7707a5@nixpkgs.nixlore.dev>
References: <214021@nixpkgs.nixlore.dev> <214021.patch.6861ef7707a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021#discussion_r1394788355
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -164,6 +164,53 @@ rec {
>    */
>    imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
>  
> +  /* Like `filter`, but with an index. O(n) complexity.

```suggestion
  /* Like `filter`, but with an index. O(n) complexity. Strict in all elements (`a`) unless the predicate function is constant with regard to the elements.
```
