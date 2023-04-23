From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various python updates and fixes
Date: Sun, 23 Apr 2023 21:01:28 +0000
Message-ID: <227329.rc1174651749@nixpkgs.nixlore.dev>
In-Reply-To: <227329.patch.18bf35d603d2@nixpkgs.nixlore.dev>
References: <227329@nixpkgs.nixlore.dev> <227329.patch.18bf35d603d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227329#discussion_r1174651749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-redis/default.nix b/pkgs/development/python-modules/django-redis/default.nix
> @@ -66,6 +67,11 @@ buildPythonPackage {
>      pytestCheckHook
>    ];
>  
> +  pytestFlagsArray = lib.optionals (pythonAtLeast "3.11") [
> +    # DeprecationWarning: 'cgi' is deprecated and slated for removal in Python 3.13
> +    "-W" "ignore::DeprecationWarning"
> +  ];

Should we maybe just add that by default to pytestCheckHook? I think it falls in a similar category as Werror which is most useful for upstream developers
