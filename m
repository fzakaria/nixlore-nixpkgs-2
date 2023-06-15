From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 02:33:16 +0000
Message-ID: <222981.rc1230350619@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1230350619
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +    in
> +    _create fileset._base (recurse fileset._base fileset._tree);
> +
> +  /*
> +  A file set containing all files that are contained in a directory whose name satisfies the given predicate.
> +  Only directories under the given path are checked, this is to ensure that components outside of the given path cannot influence the result.
> +  Consequently this function does not accept a file set as an argument.
> +  If you need to filter files in a file set based on components, use `intersect myFileSet (directoryFilter myPredicate myPath)` instead.

```suggestion

  If you need to filter files in a file set based on path components, use `intersect myFileSet (directoryFilter myPredicate myPath)` instead.
```
