From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrByPath function
Date: Mon, 15 Nov 2021 17:44:31 +0000
Message-ID: <145952.rc749550699@nixpkgs.nixlore.dev>
In-Reply-To: <145952.rc749344299@nixpkgs.nixlore.dev>
References: <145952@nixpkgs.nixlore.dev> <145952.rc749344299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952#discussion_r749550699
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -74,10 +74,34 @@ rec {
> [...]
> +     Example:
> +       mapAttrByPath ["a"] { a = { b = 5; }; } (x: { c = x.b - 2; })
> +       => {a = { c = 3; }; }
> +  */
> +  mapAttrByPath = attrPath: set: f:
> +    let
> +      errorMsg = "cannot find attribute `${concatStringsSep "." attrPath}`";
> +      recur = attrPath: set:

> one may want to pass an empty path and have it work as simply a function application

This is good.
I was mostly concerned about the error message quality and good variable naming.

The more useful information you present in an error message, the greater than chance that the expression author can understand the problem without a debugging session. When the value is of the wrong type, that is important information, because it can mean that the expression author needs to change a value, rather than add to an attrset.

> Maybe `set` could be named something else but I could not think of anything better. What do you think?

`value` will do.
