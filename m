From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 09 Dec 2022 22:45:14 +0000
Message-ID: <175649.rc1044894747@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc1044857453@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc1044857453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1044894747
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +        # declare -ax string=([0]="world" [1]="testing-string" [2]="hello")
> +        buildCommand = ''
> +          declare -p string
> +          appendToVar string hello
> +          prependToVar string world
> +          declare -p string
> +
> +          [[ $string == "world testing-string hello" ]] || (echo "'\$string' was not 'world testing-string hello'" && false)

could something like this is the functions
```
if [[ "$(declare -p string)" =~ "declare -a" ]]; then
    echo array
else
    echo no array
fi
```
