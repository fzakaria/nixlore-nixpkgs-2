From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Wed, 20 Sep 2023 20:37:11 +0000
Message-ID: <255025.rc1332156334@nixpkgs.nixlore.dev>
In-Reply-To: <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev> <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1332156334
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -105,27 +154,131 @@ The only way to change which files get added to the store is by changing the `fi
> [...]
> +      }) arg;
> +
> +      filesets = _coerceMany "lib.fileset.unions" annotated;
> +    in
> +    if ! isList arg then
> +      throw "lib.fileset.unions: Expected argument to be a list, but got a ${typeOf arg}."
> +    else if arg == [ ] then
> +      # TODO: This could be supported, but requires an extra internal representation for the empty file set

```suggestion
      # TODO: This could be supported, but requires an extra internal representation for the empty file set, which would be special for not having a root.
```
