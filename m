From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Fri, 26 Nov 2021 01:50:24 +0000
Message-ID: <146234.rc757184064@nixpkgs.nixlore.dev>
In-Reply-To: <146234.patch.3b050bd9c3a9@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.patch.3b050bd9c3a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r757184064
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -1,19 +1,40 @@
> [...]
> +  buildInputs = [
> +    swig libffi
> +  ];
>  
> -  configureFlags = lib.optional stdenv.isDarwin [ "--build=x86_64-apple-darwin" ];
> +  passthru = { inherit bootForth; };
> +
> +  configureFlags = # [ "--enable-lib" ] ++

```suggestion
  configureFlags =
```
