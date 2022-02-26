From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Sat, 26 Feb 2022 10:25:09 +0000
Message-ID: <154764.rc815295619@nixpkgs.nixlore.dev>
In-Reply-To: <154764.rc814945586@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.rc814945586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r815295619
X-GitHub-Login: gador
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

thanks for your input. I switched to the default builder (setuptools)
