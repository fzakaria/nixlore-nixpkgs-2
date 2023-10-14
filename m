From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.getExe': check arguments
Date: Sat, 14 Oct 2023 21:13:32 +0000
Message-ID: <260971.rc1359647536@nixpkgs.nixlore.dev>
In-Reply-To: <260971.patch.d7c49ca71527@nixpkgs.nixlore.dev>
References: <260971@nixpkgs.nixlore.dev> <260971.patch.d7c49ca71527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260971#discussion_r1359647536
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -162,5 +162,10 @@ rec {
> [...]
>         => "/nix/store/5rs48jamq7k6sal98ymj9l4k2bnwq515-imagemagick-7.1.1-15/bin/convert"
>    */
> -  getExe' = x: y: "${lib.getBin x}/bin/${y}";
> +  getExe' = x: y:
> +    if !lib.isDerivation x
> +    then throw "A non-derivation value has been passed to lib.getExe"
> +    else if builtins.length (lib.splitString "/" y) > 1
> +    then throw "A nested path has been passed to lib.getExe"

```suggestion
    then throw "${y} can not be a path"
```
