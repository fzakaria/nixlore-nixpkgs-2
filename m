From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:50:05 +0000
Message-ID: <154764.rc783927408@nixpkgs.nixlore.dev>
In-Reply-To: <154764.r851662817@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.r851662817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783927408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-gravatar/default.nix b/pkgs/development/python-modules/flask-gravatar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  # depends on pytest-pep8 which is abandoned, not going to bother
> +  doCheck = false;
> +
> +  preBuild = ''
> +    sed "s|tests_require=tests_require,||g" -i setup.py
> +    sed "s|extras_require=extras_require,||g" -i setup.py
> +    sed "s|setup_requires=setup_requires,||g" -i setup.py

```suggestion
    sed -i setup.py \
      -e "s|tests_require=tests_require,||g" \
      -e "s|extras_require=extras_require,||g" \
     -e "s|setup_requires=setup_requires,||g"
```
