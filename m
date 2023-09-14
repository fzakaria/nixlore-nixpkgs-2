From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Thu, 14 Sep 2023 10:36:43 +0000
Message-ID: <255025.rc1325754160@nixpkgs.nixlore.dev>
In-Reply-To: <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev> <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1325754160
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -123,9 +172,113 @@ The only way to change which files get added to the store is by changing the `fi
> [...]
> +    # A list of file sets.
> +    # Must contain at least 1 element.
> +    # The elements can also be paths,
> +    # which get [implicitly coerced to file sets](#sec-fileset-path-coercion).
> +    filesets:
> +    let
> +      # We cannot rename matched attribute arguments, so let's work around it with an extra `let in` statement
> +      maybeFilesets = filesets;

```suggestion
      filesetlikes = filesets;
```

as before. Not a pretty name. Alternative:

```suggestion
      arg = filesets;
```

Actually this is also a nixdoc bug IMO, because the identifier is _not_ part of the public interface.
