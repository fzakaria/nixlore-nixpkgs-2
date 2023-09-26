From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 26 Sep 2023 01:32:01 +0000
Message-ID: <257351.rc1336530237@nixpkgs.nixlore.dev>
In-Reply-To: <257351.rc1336478853@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev> <257351.rc1336478853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#discussion_r1336530237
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

> To be clear, that helper function would also be internal.

Ah I see. I'm not sure if it's worth it, the implementation never has different behavior depending on whether an attribute exists or not. It only accesses attributes or not, so any misspelling of the attribute name will become an error, though only dynamically once it's evaluated. So as long as all code paths get checked with the tests (which is the case), it should be fine.

> Besides being returned for an empty union, isn't its unique property that its the identity of any union operation?
>  You may consider `_isUnionIdentity`.

True, I guess that could work too, it feels a little recursive though :)
