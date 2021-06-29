From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 29 Jun 2021 21:56:00 +0000
Message-ID: <128632.rc660990897@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.a3510b8eb61e@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.a3510b8eb61e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r660990897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
> @@ -26,23 +26,15 @@
> [...]
> -    (fetchpatch {
> -      name = "flask_jwt_extended-and-pyjwt-patch";
> -      url = "https://github.com/dpgaspar/Flask-AppBuilder/commit/7097a7b133f27c78d2b54d2a46e4a4c24478a066.patch";
> -      sha256 = "sha256-ZpY8+2Hoz3z01GVtw2OIbQcsmAwa7iwilFWzgcGhY1w=";
> -      includes = [ "flask_appbuilder/security/manager.py" "setup.py" ];
> -    })
> -  ];
> +  patches = [ ./7097a7b133f27c78d2b54d2a46e4a4c24478a066.patch ];

Why are we not fetching this commit? Please name it a bit better than the commit sha.
