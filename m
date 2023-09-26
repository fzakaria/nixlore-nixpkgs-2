From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 26 Sep 2023 00:18:33 +0000
Message-ID: <257351.rc1336498396@nixpkgs.nixlore.dev>
In-Reply-To: <257351.rc1336478853@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev> <257351.rc1336478853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#discussion_r1336498396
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

I wanted to avoid calling it that because there's multiple ways to represent an empty fileset: `null` as the tree is another representation, `{ }` is another and there's many more if you have some files in the base path.
