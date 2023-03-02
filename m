From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: allow enabling framework on darwin
Date: Thu, 02 Mar 2023 13:47:45 +0000
Message-ID: <208636.rc1123125249@nixpkgs.nixlore.dev>
In-Reply-To: <208636.patch.a440e955e049@nixpkgs.nixlore.dev>
References: <208636@nixpkgs.nixlore.dev> <208636.patch.a440e955e049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208636#discussion_r1123125249
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -518,7 +532,7 @@ in with passthru; stdenv.mkDerivation {
>        high level dynamic data types.
>      '';
>      license = licenses.psfl;
> -    platforms = with platforms; linux ++ darwin;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.linux ++ platforms.darwin;
```
Why not `platforms.unix`? (Wonder if we have BSD, hows that supposed to be?)
