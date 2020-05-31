From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sun, 31 May 2020 09:00:07 +0000
Message-ID: <89164.rc432925561@nixpkgs.nixlore.dev>
In-Reply-To: <89164.patch.730deaddcff3@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev> <89164.patch.730deaddcff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#discussion_r432925561
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
> @@ -14,29 +14,28 @@ let
> [...]
>    };
>  
>    LC_ALL = "en_US.UTF-8";
>  
>    postPatch = ''
>      # pipenv invokes python in a subprocess to create a virtualenv
> +    # and to call setup.py
>      # it uses sys.executable which will point in our case to a python that

> \# It uses sys.executable [...]

Well, after the substitution, it won't, that's the point. So maybe this should be

```suggestion
    # pipenv invokes python in a subprocess to create a virtualenv
    # and to call setup.py
    # it would use sys.executable, which in our case points to a python that
```
