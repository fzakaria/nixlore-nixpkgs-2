From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: move libxml2 to propagatedBuildInputs
Date: Thu, 01 Jul 2021 21:08:14 +0000
Message-ID: <128586.rc662592939@nixpkgs.nixlore.dev>
In-Reply-To: <128586.patch.9c8b0b03263b@nixpkgs.nixlore.dev>
References: <128586@nixpkgs.nixlore.dev> <128586.patch.9c8b0b03263b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128586#discussion_r662592939
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
> @@ -51,10 +51,10 @@ in stdenv.mkDerivation (rec {
> [...]
>      ++ optionals enableManpages [ python3.pkgs.sphinx python3.pkgs.recommonmark ];
>  
> -  buildInputs = [ libxml2 libffi ]
> +  buildInputs = [ libffi ]
>      ++ optional enablePFM libpfm; # exegesis
>  
> -  propagatedBuildInputs = [ ncurses zlib ];
> +  propagatedBuildInputs = [ ncurses zlib libxml2 ];

```suggestion
  propagatedBuildInputs = [
    ncurses
    zlib
  ] ++ lib.optionals stdenv.isStatic [
    libxml2 
  ];
```
