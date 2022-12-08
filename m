From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 08 Dec 2022 22:10:32 +0000
Message-ID: <205190.rc1043871571@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1043871571
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +  - :heavy_plus_sign: We don't need to return the same result though
> +
> +
> +
> +### Representation of the current directory
> +[curdir]: #representation-of-the-current-directory
> +
> +Context: The current directory can be represented with `.` or `./` or `./.`

Nix does not have a concept of current directory, except in the path expression parsing stage. This is transparent to anything written in the language.
We do need a term for the first argument of the path join operation or relative path resolution operation. In a web context, this would be the "base".
We could say that the _base_ of a Nix file is the directory that contains the file, for the purpose of resolving a path expression to a path value.
Similarly we could have `lib.path.join base subpath`.

```suggestion
Context: The relative path that produces the base can be represented with `.` or `./` or `./.`
```

We might want to start the document with a terminology section. That section should be clear of any design uncertainty. We can discuss decisions made in the terminology in one of these context / decision sections.
