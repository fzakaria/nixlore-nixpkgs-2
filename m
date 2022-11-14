From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs/stdenv: Document updateScript features
Date: Mon, 14 Nov 2022 13:20:13 +0000
Message-ID: <200951.rc1021525719@nixpkgs.nixlore.dev>
In-Reply-To: <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
References: <200951@nixpkgs.nixlore.dev> <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200951#discussion_r1021525719
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -309,13 +309,51 @@ The attribute can also contain a list, a script followed by arguments to be pass
> [...]
> +};
> +```
> +
> +##### How update scripts are executed? {#var-passthru-updateScript-execution}
> +
> +For information about how to run update scripts, run `nix-shell maintainers/scripts/update.nix` in the root of Nixpkgs repository. The script offers several modes for finding and executing update scripts.
> +
> +Each script will be run with the `UPDATE_NIX_NAME`, `UPDATE_NIX_PNAME`, `UPDATE_NIX_OLD_VERSION` and `UPDATE_NIX_ATTR_PATH` environment variables set respectively to the name, pname, old version and attribute path of the package it is supposed to update.

This would be much easier to read as a list with annotations. Please fill in something reasonable, I just made things up to show the idea.

```suggestion
Each script will be run with the following environment variables set according to the package being updated:

 - `UPDATE_NIX_NAME` - ???
 - `UPDATE_NIX_PNAME` - package name
 
   Example: `clang`
   
-  `UPDATE_NIX_OLD_VERSION` - old package version to update

   Example: `11.1.0`
   
- `UPDATE_NIX_ATTR_PATH` - attribute path of the package

   Example: `llvmPackages.clang-unwrapped`
   
```

The term "attribute path" apparently is nowhere really defined except implicitly in [`attrsets.nix`](https://github.com/NixOS/nixpkgs/blob/5bc1b01a403e071500a3b0659364fb6ee20391e1/lib/attrsets.nix#L15-L30), one currently has to know that it means roughly "a sequence of attribute names to resolve to get to that value". In this context it's also missing that the attribute this path belongs to, which is probably the one in `all-packages.nix`, but how would one know exactly?
