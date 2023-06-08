From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 08 Jun 2023 20:41:59 +0000
Message-ID: <222981.rc1223528965@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1210207680@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1210207680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1223528965
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,856 @@
> [...]
> +  /*
> +  Import a file set into the store.
> +  This function takes an attribute set as an argument with these attributes:
> +
> +  - `fileset`: The set of files to import into the store.
> +    Use the `lib.fileset` combinator functions to define this value.
> +
> +  - `entryPoint`: The local directory that the resulting directory should focus on, meaning that if you `cd` into the resulting directory, all files in the fileset are accessible at paths relative to the `entryPoint`.

I've now done a redesign of the store importing functionality. It's much more straightforward now, there's just a `lib.fileset.toSource { root, fileset }`, which works as one would expect.

In turn I improved the `mkDerivation` integration, now supporting this:
```nix
stdenv.mkDerivation {
  srcFileset = lib.fileset.unions [
    ./Makefile
    ./src
  ];
  srcWorkDir = ./.;
  #...
}
```
