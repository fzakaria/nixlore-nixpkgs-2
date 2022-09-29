From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function `rebuildDependencyClosure` that produces an efficient closure for offline rebuilds
Date: Thu, 29 Sep 2022 17:47:54 +0000
Message-ID: <180529.c1262609569@nixpkgs.nixlore.dev>
In-Reply-To: <180529@nixpkgs.nixlore.dev>
References: <180529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180529#issuecomment-1262609569
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> rebuildDependencyClosure =
>   { base # derivation representing a current or old version of a package, configuration `toplevel`, etc
>   , next # derivation representing a new version of a package, an altered configuration, etc
>   }:
>     # ...
>     # 1. compute which derivations are in next but not in base (by .drv store path)
>     # 2. write all the referenced outputs of those derivation to a file in `$out`
> ```

I have some doubts whether this is feasible without pulling all of the build closure's outputs as dependencies of the produced derivation (which in turn produces the optimized list)

We'll need to
 - `builtins.unsafeDiscardOutputDependency` in order to avoid downloading every output all the way up to bootstrap blobs;
 - then compute the paths;
 - then treat them as proper dependencies once more.

It seems that we'll need RFC92 `outputOf` to produce a dynamic derivation that recovers the selected output dependencies.
@Ericson2314 does that make sense? How's the RFC92 implementation progress?
