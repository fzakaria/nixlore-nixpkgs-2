From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.intersection`: init
Date: Wed, 11 Oct 2023 11:03:22 +0000
Message-ID: <257356.rc1354734283@nixpkgs.nixlore.dev>
In-Reply-To: <257356.rc1354648955@nixpkgs.nixlore.dev>
References: <257356@nixpkgs.nixlore.dev> <257356.rc1354648955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257356#discussion_r1354734283
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -143,6 +143,33 @@ Arguments:
> [...]
> +
> +The base path of the result of an `intersection` is the longest base path of the arguments.
> +E.g. the base path of `intersection ./foo ./foo/bar` is `./foo/bar`.
> +Meanwhile `intersection ./foo ./bar` returns the empty file set without a base path.
> +
> +Arguments:
> +- Alternative: Use the common prefix of all base paths as the resulting base path
> +  - (-) This is unnecessarily strict, because the purpose of the base path is to track the directory under which files _could_ be in the file set.

It's not defined like that yet. It's a bit tricky because file sets can be empty but still have a base path, but I think it could be done with some careful wording
