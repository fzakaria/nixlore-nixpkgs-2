From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.leveldb-haskell: fix build
Date: Sat, 02 Apr 2022 10:55:32 +0000
Message-ID: <166892.rc841062296@nixpkgs.nixlore.dev>
In-Reply-To: <166892.patch.96d3a051c615@nixpkgs.nixlore.dev>
References: <166892@nixpkgs.nixlore.dev> <166892.patch.96d3a051c615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166892#discussion_r841062296
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -23,6 +23,12 @@ self: super: {
>    # There are numerical tests on random data, that may fail occasionally
>    lapack = dontCheck super.lapack;
>  
> +  # fix tests failure for base≥4.15
> +  leveldb-haskell = appendPatch (fetchpatch {
> +    url = "https://github.com/kim/leveldb-haskell/pull/41.patch";

Using the commit is a bit more robust as it wouldn't change content on a force push:

```suggestion
    url = "https://github.com/kim/leveldb-haskell/commit/f5249081f589233890ddb1945ec548ca9fb717cf.patch";
```
