From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-picklefield: Source from Github, fix test and build
Date: Sun, 06 Sep 2020 17:20:58 +0000
Message-ID: <97300.rc484094165@nixpkgs.nixlore.dev>
In-Reply-To: <97300.patch.b55db43c5493@nixpkgs.nixlore.dev>
References: <97300@nixpkgs.nixlore.dev> <97300.patch.b55db43c5493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97300#discussion_r484094165
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
> @@ -1,16 +1,25 @@
> [...]
>  
>    propagatedBuildInputs = [ django ];
>  
> +  dontUseSetuptoolsCheck = true;
> +
> +  # Taken from project's tox.ini
> +  checkPhase = ''
> +    python3 -m django test -v3 --settings=tests.settings

to support alt interpreters such as pypy
```suggestion
    ${python.interpreter} -m django test -v3 --settings=tests.settings
```
