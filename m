From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sun, 31 May 2020 08:52:11 +0000
Message-ID: <89164.rc432924886@nixpkgs.nixlore.dev>
In-Reply-To: <89164.patch.730deaddcff3@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev> <89164.patch.730deaddcff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#discussion_r432924886
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
> @@ -14,29 +14,28 @@ let
> [...]
>    LC_ALL = "en_US.UTF-8";
>  
>    postPatch = ''
>      # pipenv invokes python in a subprocess to create a virtualenv
> +    # and to call setup.py
>      # it uses sys.executable which will point in our case to a python that
> -    # does not have virtualenv.
> +    # does not have requirement dependencies.

What are "requirement dependencies"? Did you mean "required dependencies", maybe?

```suggestion
    # does not have required dependencies.
```
or even
```suggestion
    # does not have the required dependencies.
```
