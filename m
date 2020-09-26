From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.blessed: 1.15.0 -> 1.17.10
Date: Sat, 26 Sep 2020 22:43:44 +0000
Message-ID: <98886.rc495502754@nixpkgs.nixlore.dev>
In-Reply-To: <98886.patch.44cb5ca1f6c1@nixpkgs.nixlore.dev>
References: <98886@nixpkgs.nixlore.dev> <98886.patch.44cb5ca1f6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98886#discussion_r495502754
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
> @@ -2,35 +2,22 @@
> [...]
>    checkInputs = [ pytest mock glibcLocales ];
>  
> +  # Default tox.ini parameters don't work with pytest
>    checkPhase = ''
> -    LANG=en_US.utf-8 py.test blessed/tests
> +    mv tox.ini ignore.ini
> +    pytest
> +    mv ignore.ini tox.ini

it's common for tox.ini to interfer with the sandbox environment, i would just remove it. It doesn't get installed, so you dont have to worry about restoring it.
```suggestion
    rm tox.ini
    pytest
```
