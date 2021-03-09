From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.amazonka: Unbreak by fetching patch
Date: Tue, 09 Mar 2021 08:20:16 +0000
Message-ID: <115484.rc590061071@nixpkgs.nixlore.dev>
In-Reply-To: <115484.patch.b5628fc7ad69@nixpkgs.nixlore.dev>
References: <115484@nixpkgs.nixlore.dev> <115484.patch.b5628fc7ad69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115484#discussion_r590061071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1617,4 +1617,14 @@ self: super: {
> [...]
>    });
>  
> +  # while waiting for a new release: https://github.com/brendanhay/amazonka/pull/572
> +  amazonka = appendPatches (doJailbreak super.amazonka) [
> +    (pkgs.fetchpatch {
> +      stripLen = 1;
> +      url =
> +        "https://github.com/brendanhay/amazonka/commit/43ddd87b1ebd6af755b166e16336259ec025b337.patch";

```suggestion
      url = "https://github.com/brendanhay/amazonka/commit/43ddd87b1ebd6af755b166e16336259ec025b337.patch";
```
