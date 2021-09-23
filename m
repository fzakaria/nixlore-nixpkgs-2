From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-migrate: fix build
Date: Thu, 23 Sep 2021 21:24:10 +0000
Message-ID: <138415.rc715165745@nixpkgs.nixlore.dev>
In-Reply-To: <138415.rc715164576@nixpkgs.nixlore.dev>
References: <138415@nixpkgs.nixlore.dev> <138415.rc715164576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138415#discussion_r715165745
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-migrate/default.nix b/pkgs/development/python-modules/flask-migrate/default.nix
> @@ -1,25 +1,47 @@
> [...]
> +, flask_sqlalchemy
> +, python
> +}:
>  
>  buildPythonPackage rec {
>    pname = "Flask-Migrate";
>    version = "3.1.0";
> +  format = "setuptools";

We plan to migrate away from a default format in the future.
