From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Thu, 14 Sep 2023 10:33:08 +0000
Message-ID: <255025.rc1325749953@nixpkgs.nixlore.dev>
In-Reply-To: <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev> <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1325749953
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -78,20 +120,27 @@ The only way to change which files get added to the store is by changing the `fi
> [...]
> +      maybeFileset = fileset;
>      in
>      let
> -      fileset = _coerce "lib.fileset.toSource: `fileset`" filesetPath;
> +      fileset = _coerce "lib.fileset.toSource: `fileset`" maybeFileset;
>        rootFilesystemRoot = (splitRoot root).root;
>        filesetFilesystemRoot = (splitRoot fileset._internalBase).root;
> +      filter = _toSourceFilter fileset;

```suggestion
      sourceFilter = _toSourceFilter fileset;
```

Not to confuse it with `filter` on lists. (Not sure if actually shadowed, but still)
