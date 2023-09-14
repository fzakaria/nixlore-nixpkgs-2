From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] `lib.fileset.union`, `lib.fileset.unions`: init
Date: Thu, 14 Sep 2023 08:13:12 +0000
Message-ID: <255025.rc1325556045@nixpkgs.nixlore.dev>
In-Reply-To: <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev> <255025.patch.94e103ee3f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1325556045
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -266,9 +325,92 @@ rec {
> [...]
> +      # E.g. `union /foo/bar /foo/baz` has the base path /foo
> +      # So the tree under `/foo/bar` gets nested under `{ bar = ...; ... }`,
> +      # while the tree under `/foo/baz` gets nested under `{ baz = ...; ... }`
> +      # Therefore allowing combined operations over them.
> +      trees = map (fileset:
> +        _nestTree
> +          commonBase
> +          (drop commonBaseComponentsCount fileset._internalBaseComponents)

```suggestion
      # A list of filesetTree's that all have the same base path
      # This is achieved by nesting the trees into the components they have over the common base path
      # E.g. `union /foo/bar /foo/baz` has the base path /foo
      # So the tree under `/foo/bar` gets nested under `{ bar = ...; ... }`,
      # while the tree under `/foo/baz` gets nested under `{ baz = ...; ... }`
      # Therefore allowing combined operations over them.
      trees = map (fileset:
        _nestTree
          commonBase
          (drop (length commonBaseComponents) fileset._internalBaseComponents)
```

I think that's clear enough
