From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Sat, 15 Jul 2023 23:34:13 +0000
Message-ID: <243459.rc1264584065@nixpkgs.nixlore.dev>
In-Reply-To: <243459.patch.d8e740ab9ebb@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.patch.d8e740ab9ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264584065
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-pHCQ5dePk2VhYNf/Ka+sovIn2OAVYHnLQhPFVjKmgb4=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pytest.ini --replace "-K" ""
> +    # all other tests require docker
> +    shopt -s extglob
> +    rm -rf tests/!(test_lru_cache.py|test_parsers.py|test_retry.py|test_utils.py)

`disabledTestPaths` seems the cleaner solution here.
