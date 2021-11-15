From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrByPath function
Date: Mon, 15 Nov 2021 14:23:46 +0000
Message-ID: <145952.rc749371922@nixpkgs.nixlore.dev>
In-Reply-To: <145952.rc749344299@nixpkgs.nixlore.dev>
References: <145952@nixpkgs.nixlore.dev> <145952.rc749344299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952#discussion_r749371922
X-GitHub-Login: ghost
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

`set`does not have to be an attrset and I decided to leave that generality in there deliberately, as there may be a few rare but practical cases in which one may want to pass an empty path and have it work as simply a function application - this makes it a bit simpler both conceptually and in implementation, since that is also the base case.
If we are passed a path but `set` is not an attrset, the `?` operator will return false and we are going to throw normally.
Maybe `set` could be named something else but I could not think of anything better.
What do you think?
