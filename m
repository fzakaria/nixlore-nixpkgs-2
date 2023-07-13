From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake.nix: inject Nixpkgs revision into `lib`
Date: Thu, 13 Jul 2023 12:01:51 +0000
Message-ID: <242732.rc1262458831@nixpkgs.nixlore.dev>
In-Reply-To: <242732.patch.158a448af32d@nixpkgs.nixlore.dev>
References: <242732@nixpkgs.nixlore.dev> <242732.patch.158a448af32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242732#discussion_r1262458831
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -354,14 +354,14 @@ rec {
>  
>      Type: bool -> string -> a -> a
>    */
> -  warnIf = cond: msg: if cond then warn msg else x: x;
> +  warnIf = cond: msg: if cond then lib.warn msg else x: x;

```suggestion
  warnIf = cond: msg: if cond then warn msg else x: x;
```

Please bring the functions we need into scope with `let inherit` so that we save an attribute lookup, which could be relevant in some code. It also keeps the git blame a bit cleaner.
(Applies to all `lib.` changes in this file)
