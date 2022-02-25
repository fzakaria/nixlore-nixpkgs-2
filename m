From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Fri, 25 Feb 2022 17:10:53 +0000
Message-ID: <154764.rc814945586@nixpkgs.nixlore.dev>
In-Reply-To: <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r814945586
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +    echo MINIFY_HTML = False >> pip-build/pgadmin4/config_distro.py
> +
> +    echo Creating manifest...
> +    echo recursive-include pgadmin4 \* > pip-build/MANIFEST.in
> +
> +    echo Building wheel...
> +    cd pip-build
> +    ${python3}/bin/python ../pkg/pip/setup_pip.py bdist_wheel

the default builder does this. The above could be put in `preBuild`
