From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix paperless and other Python pkgs
Date: Thu, 10 Sep 2020 02:38:53 +0000
Message-ID: <97283.rc486028237@nixpkgs.nixlore.dev>
In-Reply-To: <97283.patch.b28deb1e40ab@nixpkgs.nixlore.dev>
References: <97283@nixpkgs.nixlore.dev> <97283.patch.b28deb1e40ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97283#discussion_r486028237
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
> @@ -1,16 +1,27 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [ django ];
>  
> +  checkInputs = [ pytest pytest-django ];
> +
> +  checkPhase = ''
> +    PYTHONPATH="$(pwd):$PYTHONPATH" \

this is default behavior of `python`, but doesn't really affect the build
