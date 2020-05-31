From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sun, 31 May 2020 08:49:55 +0000
Message-ID: <89164.rc432924725@nixpkgs.nixlore.dev>
In-Reply-To: <89164.patch.730deaddcff3@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev> <89164.patch.730deaddcff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#discussion_r432924725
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

The grammar is somewhat off here. (It was already off with the original comment, but while we're changing this part, let's fix it.) I think "It uses" starts a new sentence, so let's place a full stop and proceed with a capital letter:

```suggestion
    # pipenv invokes python in a subprocess to create a virtualenv
    # and to call setup.py.
    # It uses sys.executable which will point in our case to a python that
```
