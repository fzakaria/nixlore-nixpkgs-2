From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 26 Sep 2023 01:03:29 +0000
Message-ID: <257351.rc1336517687@nixpkgs.nixlore.dev>
In-Reply-To: <257351.rc1336478853@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev> <257351.rc1336478853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#discussion_r1336517687
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -41,9 +41,14 @@ An attribute set with these values:
> [...]
>    Tag to indicate this value is a file set.
>  
> -- `_internalVersion` (constant `2`, the current version):
> +- `_internalVersion` (constant `3`, the current version):
>    Version of the representation.
>  
> +- `_internalIsEmptySingleton` (bool):
> +  Whether this file set is the singleton representing an empty file set.

At least currently no base path also means no tree and the other way around, so yeah it might be okay to word it like that. In the end it doesn't matter much since indeed it is internal.

> Also why isn't this property returned by a function? While it's all internal and users should not mess with it, the new field introduces another moving part and opportunity for error.

It's not relevant for the user, it's an implementation detail. To the user it behaves just like they would expect. Exposing this as a function would expose implementation details.

Yeah it's another moving part, but it'll be especially needed with `lib.fileset.intersect`, which I just opened: https://github.com/NixOS/nixpkgs/pull/257356
