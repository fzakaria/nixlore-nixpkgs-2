From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.asserts.assertAll: init
Date: Tue, 07 Feb 2023 19:38:43 +0000
Message-ID: <215166.rc1099117695@nixpkgs.nixlore.dev>
In-Reply-To: <215166.rc1099021050@nixpkgs.nixlore.dev>
References: <215166@nixpkgs.nixlore.dev> <215166.rc1099021050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215166#discussion_r1099117695
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -50,4 +57,36 @@ rec {
> [...]
>  
> +  /*
> +  Assert that a condition holds for all elements of a list. If it doesn't,
> +  the first element violating the condition and its index will be given to
> +  construct an error message.
> +
> +  Type:
> +    assertAll :: (a -> Bool) -> [a] -> (Int -> a -> String) -> Bool

1. Yes, and to make it like RFC 135, it should be

``` nix
assertAll = {success, message}: list: ...
```
2. Sounds good. Possibly with an index attached? Needs more thinking and discussion.
