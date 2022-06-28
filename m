From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Tue, 28 Jun 2022 01:35:18 +0000
Message-ID: <178749.rc907940002@nixpkgs.nixlore.dev>
In-Reply-To: <178749.patch.0bae8e87bbe6@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev> <178749.patch.0bae8e87bbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#discussion_r907940002
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmscon/default.nix b/pkgs/os-specific/linux/kmscon/default.nix
> @@ -33,14 +36,22 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
> -    autoreconfHook
> +    meson
>      docbook_xsl
>      pkg-config
>    ];
>  
> +  patches = [ ./0001-tests-fix-warnings.patch ]; # https://github.com/Aetf/kmscon/commit/b65f4269b03de580923ab390bde795e7956b633f

Put the comments before the patches. It is more readable.
```
  patches = [ 
    # https://github.com/Aetf/kmscon/commit/b65f4269b03de580923ab390bde795e7956b633f
    ./0001-tests-fix-warnings.patch 
  ];
```
----------

Way better, in this case you should use fetchpatch

```suggestion
  patches = [
    (fetchpatch {
       name = "0001-tests-fix-warnings.patch";
       # Below is a trick: add `.patch` extension after the GitHub URL, and it will show you a raw patch file
       url = "https://github.com/Aetf/kmscon/commit/b65f4269b03de580923ab390bde795e7956b633f.patch";
       sha256 = ""; # run the expression, and the error message will tell you the true, expected hash 
     };)
  ];
