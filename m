From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{hasPrefix,removePrefix}`: init
Date: Wed, 19 Jul 2023 15:56:08 +0000
Message-ID: <243511.rc1268285791@nixpkgs.nixlore.dev>
In-Reply-To: <243511.rc1264157518@nixpkgs.nixlore.dev>
References: <243511@nixpkgs.nixlore.dev> <243511.rc1264157518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243511#discussion_r1268285791
X-GitHub-Login: roberth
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

Or avoid completely and use continuation passing.

`handlePrefix :: { prefix :: [a], onSuffix :: [a] -> r, onMismatch :: r } -> [a] -> r`
