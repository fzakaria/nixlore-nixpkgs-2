From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-kcc: init at 4.0.0
Date: Fri, 21 Aug 2020 15:34:00 +0000
Message-ID: <95891.rc474773816@nixpkgs.nixlore.dev>
In-Reply-To: <95891.patch.cfa59f2cdb7c@nixpkgs.nixlore.dev>
References: <95891@nixpkgs.nixlore.dev> <95891.patch.cfa59f2cdb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95891#discussion_r474773816
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kcc/default.nix b/pkgs/development/compilers/kcc/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig boost asciidoc bison flex ];
> +
> +  meta = with stdenv.lib; {
> +    homepage    = "https://knightos.org/";
> +    description = "KnightOS C compiler";
> +    license     = licenses.gpl2;

`gpl2` is deprecated, use `gpl2Only` or `gpl2Plus`. The source files seem to have the *or later* wording in the license header, so probably the latter:

```suggestion
    license     = licenses.gpl2Plus;
```
