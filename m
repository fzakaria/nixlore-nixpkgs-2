From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: init
Date: Mon, 23 Oct 2023 00:28:06 +0000
Message-ID: <260265.rc1368010093@nixpkgs.nixlore.dev>
In-Reply-To: <260265.patch.f4e004304952@nixpkgs.nixlore.dev>
References: <260265@nixpkgs.nixlore.dev> <260265.patch.f4e004304952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260265#discussion_r1368010093
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -587,6 +587,73 @@ done
> [...]
> +checkFileset 'fileFilter (file: abort "this is not needed") _emptyWithoutBase'
> +
> +# The predicate must be able to handle extra attributes
> +touch a
> +expectFailure 'toSource { root = ./.; fileset = fileFilter ({ name, type }: true) ./.; }' 'called with unexpected argument '\''"lib.fileset.fileFilter: The predicate function passed as the first argument must be able to handle extra attributes for future compatibility. If you'\''re using `\{ name, file \}:`, use `\{ name, file, ... \}:` instead."'\'
> +rm -rf -- *
> +
> +# .name is the name, and it wors correctly, even recursively

```suggestion
# .name is the name, and it works correctly, even recursively
```
