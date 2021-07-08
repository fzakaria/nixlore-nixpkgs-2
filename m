From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Thu, 08 Jul 2021 11:47:24 +0000
Message-ID: <128632.rc666118949@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.f41d6886eea4@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.f41d6886eea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r666118949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
> @@ -1,20 +1,39 @@
> [...]
> +    repo = "sqlalchemy_jsonfield";
> +    rev = version;
> +    sha256 = "1g5hwcnx7w7vv2021kfcsrnaflpvx6jbyvs6g5p185aipiq3j575";
> +    leaveDotGit = true;
>    };
>  
> -  buildInputs = [ setuptools-scm ];
> +  nativeBuildInputs = [ git setuptools-scm ];

Can we use ``SETUPTOOLS_SCM_PRETEND_VERSION = "v${version}";`` instead of git and leaving .git?
