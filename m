From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Fri, 19 May 2023 15:51:19 +0000
Message-ID: <222981.rc1199117536@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1174593352@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1174593352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1199117536
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,580 @@
> [...]
> +                    if pred set
> +                    then type
> +                    else null
> +              ) (directoryEntries path tree);
> +          in create (filterTree base "directory");
> +
> +        /*
> +        Limit a file set to only the files for which any path component satisfies some predicate.

This again changed a bit: The type of `directoryMatches` is now `(String -> Bool) -> Path -> FileSet`. It doesn't consume a fileset anymore, so this isn't really a combinator anymore, but rather it creates a new file set. The components are now relative to the given `Path`. It still won't match filenames though, because I figured it's easier to combine the result of this with another one for filenames:

```nix
union
  (directoryMatches (name: name == ".git") ./.)
  (filter (file: file.name == ".git") ./.)
```

Rather than the other way around if you need _only_ directories.

With this design, it's clear that `lib.fileset.filter` is only running on files (though maybe it should be `lib.fileset.fileFilter` again, name bikeshedding not yet done), while `lib.fileset.directoryMatches` is only running on directories. This will make it much easier to reason about than the previous `builtins.filterSource`-type functions.
