From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{hasPrefix,removePrefix}`: init
Date: Wed, 19 Jul 2023 16:01:48 +0000
Message-ID: <243511.rc1268292784@nixpkgs.nixlore.dev>
In-Reply-To: <243511.rc1264157518@nixpkgs.nixlore.dev>
References: <243511@nixpkgs.nixlore.dev> <243511.rc1264157518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243511#discussion_r1268292784
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -612,6 +612,40 @@ rec {
> [...]
> +  */
> +  removePrefix =
> +    list1:
> +    list2:
> +    if hasPrefix list1 list2 then
> +      drop (length list1) list2
> +    else
> +      throw "lib.lists.removePrefix: First argument is not a list prefix of the second argument";

Continuations would be a bit unusual for `lib`. I like the `null` option more, Rust also [does the same](https://doc.rust-lang.org/std/primitive.slice.html#method.strip_prefix)
