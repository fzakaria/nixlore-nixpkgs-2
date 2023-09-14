From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Thu, 14 Sep 2023 10:29:25 +0000
Message-ID: <255025.rc1325745589@nixpkgs.nixlore.dev>
In-Reply-To: <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev> <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1325745589
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -41,13 +41,21 @@ An attribute set with these values:
> [...]
>  
> +- `_internalBaseRoot` (path):
> +  The filesystem root of `_internalBase`, same as `(lib.path.splitRoot _internalBase).root`.
> +  This is here because this needs to be computed anyways, and this computation shouldn't be duplicated.
> +
> +- `_internalBaseComponents` (list of strings):
> +  The path components of `_internalBase`, same as `lib.path.subpath.components (lib.path.splitRoot _internalBase).subpath`.
> +  This is here because this needs to be computed anyways, and this computation shouldn't be duplicated.

```suggestion
  This is here because this needs to be computed anyway, and this computation shouldn't be duplicated.
```
