From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.2.0 -> 0.6.0
Date: Fri, 30 Dec 2022 11:17:34 +0000
Message-ID: <208157.rc1059347644@nixpkgs.nixlore.dev>
In-Reply-To: <208157.rc1059077989@nixpkgs.nixlore.dev>
References: <208157@nixpkgs.nixlore.dev> <208157.rc1059077989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208157#discussion_r1059347644
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -29,18 +30,32 @@ stdenv.mkDerivation rec {
> [...]
>    propagatedBuildInputs = [
> -    # So that the compiler can find GIR and .ui files
>      gobject-introspection
>    ];
>  
> +  postFixup = ''
> +    makeWrapperArgs="\
> +      --prefix GI_TYPELIB_PATH : $GI_TYPELIB_PATH \

I had the following error:
```
Traceback (most recent call last):
  File "/home/bene/git/nixpkgs/./result/bin/blueprint-compiler", line 37, in <module>
    from blueprintcompiler import main
  File "/nix/store/45rfii5jp79c0k5yijxawwix6xpk2cd8-blueprint-compiler-0.6.0/lib/python3.10/site-packages/blueprintcompiler/main.py", line 25, in <module>
    from .lsp import LanguageServer
  File "/nix/store/45rfii5jp79c0k5yijxawwix6xpk2cd8-blueprint-compiler-0.6.0/lib/python3.10/site-packages/blueprintcompiler/lsp.py", line 24, in <module>
    from .completions import complete
  File "/nix/store/45rfii5jp79c0k5yijxawwix6xpk2cd8-blueprint-compiler-0.6.0/lib/python3.10/site-packages/blueprintcompiler/completions.py", line 22, in <module>
    from . import gir, language
  File "/nix/store/45rfii5jp79c0k5yijxawwix6xpk2cd8-blueprint-compiler-0.6.0/lib/python3.10/site-packages/blueprintcompiler/gir.py", line 24, in <module>
    import gi # type: ignore
ModuleNotFoundError: No module named 'gi'
```
I searched for the error and found [this](https://github.com/NixOS/nixpkgs/issues/25493)  with your comment. I just used and it worked. So it needed gtk4 to get the version test to work. Maybe you can explain your suggested implementation a bit more.
