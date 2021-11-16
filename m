From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add filterAttrsRecursiveCond function
Date: Tue, 16 Nov 2021 12:44:48 +0000
Message-ID: <141934.rc750234770@nixpkgs.nixlore.dev>
In-Reply-To: <141934.patch.7cc1b04f796f@nixpkgs.nixlore.dev>
References: <141934@nixpkgs.nixlore.dev> <141934.patch.7cc1b04f796f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141934#discussion_r750234770
X-GitHub-Login: SuperSandro2000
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

This could be lib.optional.
