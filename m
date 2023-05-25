From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pandas: 1.5.3 -> 2.0.3
Date: Thu, 25 May 2023 12:37:05 +0000
Message-ID: <225662.rc1205455092@nixpkgs.nixlore.dev>
In-Reply-To: <225662.patch.d1b784a32f87@nixpkgs.nixlore.dev>
References: <225662@nixpkgs.nixlore.dev> <225662.patch.d1b784a32f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225662#discussion_r1205455092
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -2,119 +2,221 @@
> [...]
>    # Tests have relative paths, and need to reference compiled C extensions
>    # so change directory where `import .test` is able to be resolved
>    preCheck = ''
> -    cd $out/${python.sitePackages}/pandas
> +    export HOME=$TMPDIR
>      export LC_ALL="en_US.UTF-8"
> +    cd $out/${python.sitePackages}/pandas
>      PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH

think this line has no effect.
