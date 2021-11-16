From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add filterAttrsRecursiveCond function
Date: Tue, 16 Nov 2021 13:09:43 +0000
Message-ID: <141934.rc750256274@nixpkgs.nixlore.dev>
In-Reply-To: <141934.rc750234770@nixpkgs.nixlore.dev>
References: <141934@nixpkgs.nixlore.dev> <141934.rc750234770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141934#discussion_r750256274
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -135,14 +135,35 @@ rec {
> [...]
> +         (x: ... do something ...)
> +         attrs
> +  */
> +  filterAttrsRecursiveCond = cond: pred: set:
>      listToAttrs (
>        concatMap (name:
>          let v = set.${name}; in
>          if pred name v then [

Some functions in `lib` affect performance a lot, so it makes sense to lean towards plain expressions instead of simple utility functions, to avoid constructing more thunks, closures, envs, etc, than necessary.
