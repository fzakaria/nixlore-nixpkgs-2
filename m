From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Wed, 19 Jul 2023 15:21:48 +0000
Message-ID: <243520.rc1268235855@nixpkgs.nixlore.dev>
In-Reply-To: <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev> <243520.patch.7f61b01600ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#discussion_r1268235855
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -518,45 +564,55 @@ runTests {
> [...]
>    };
>  
> -  testFindFirstExample2 = {
> -    expr = findFirst (x: x > 9) 7 [ 1 6 4 ];
> -    expected = 7;
> +  testFindFirstIndexExample2 = {
> +    expr = lists.findFirstIndex (x: x > 9) null [ 1 6 4 ];
> +    expected = null;

```suggestion
    expr = lists.findFirstIndex (x: x > 9) "a very specific default" [ 1 6 4 ];
    expected = "a very specific default";
```
