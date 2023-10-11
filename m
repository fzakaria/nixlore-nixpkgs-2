From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.intersection`: init
Date: Wed, 11 Oct 2023 10:37:29 +0000
Message-ID: <257356.rc1354657796@nixpkgs.nixlore.dev>
In-Reply-To: <257356.patch.389be8db8159@nixpkgs.nixlore.dev>
References: <257356@nixpkgs.nixlore.dev> <257356.patch.389be8db8159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257356#discussion_r1354657796
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -143,6 +143,33 @@ Arguments:
> [...]
> +  - (-) This is unnecessarily strict, because the purpose of the base path is to track the directory under which files _could_ be in the file set.
> +    All files contained in `intersection ./foo ./foo/bar` will be under `./foo/bar` (never just under `./foo`), and `intersection ./foo ./bar` will never contain any files (never under `./.`).
> +    This would lead to `toSource` having to unexpectedly throw errors for cases such as `toSource { root = ./foo; fileset = intersect ./foo base; }`, where `base` may be `./bar` or `./.`.
> +  - (-) There is no benefit to the user, since base path is not directly exposed in the interface
> +
>  ### Empty directories
>  
>  File sets can only represent a _set_ of local files, directories on their own are not representable.

Nit:

```suggestion
File sets can only represent a _set_ of local files. Directories on their own are not representable.
```

Commas don't separate whole sentences, but other punctuation may.
