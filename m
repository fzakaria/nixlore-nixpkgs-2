From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: 1.3.23 -> 1.4.7
Date: Mon, 12 Apr 2021 20:45:35 +0000
Message-ID: <119232.rc611942233@nixpkgs.nixlore.dev>
In-Reply-To: <119232.rc611728261@nixpkgs.nixlore.dev>
References: <119232@nixpkgs.nixlore.dev> <119232.rc611728261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119232#discussion_r611942233
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -1,27 +1,22 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "SQLAlchemy";
> -  version = "1.3.23";
> +  version = "1.4.7";
> +
> +  disabled = !(isPy27 || pythonAtLeast "3.6");

python-2.7 is still supported by sqlalchemy-1.4. Only versions before 3.6 in the 3 series are not (i.e between 2.7 excluded to 3.5 included).

Considering we do not ship any python3 release before 3.6 in nixpkgs, it looks like this all line could be dropped altogether. I admit having the requirement explicitly stated are good, and do not mind if they are kept.
