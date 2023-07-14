From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-cacheops: update, fix build, refactor to run all tests
Date: Fri, 14 Jul 2023 10:16:34 +0000
Message-ID: <243108.rc1263562993@nixpkgs.nixlore.dev>
In-Reply-To: <243108.patch.94e8d5f9e79f@nixpkgs.nixlore.dev>
References: <243108@nixpkgs.nixlore.dev> <243108.patch.94e8d5f9e79f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243108#discussion_r1263562993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
> @@ -32,23 +44,21 @@ buildPythonPackage rec {
> [...]
> -    "test_db_agnostic_disabled"
> -  ];
> +  preCheck = ''
> +    redis-server &
> +    while ! redis-cli --scan ; do
> +      echo waiting for redis to be ready
> +      sleep 1
> +    done

Maybe there is a better way to achieve this but this should do for now
