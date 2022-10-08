From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: fix regression if no setuptools is used
Date: Sat, 08 Oct 2022 16:15:00 +0000
Message-ID: <195055.rc990659557@nixpkgs.nixlore.dev>
In-Reply-To: <195055.patch.12f9d8e7303a@nixpkgs.nixlore.dev>
References: <195055@nixpkgs.nixlore.dev> <195055.patch.12f9d8e7303a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195055#discussion_r990659557
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-output-dist-hook.sh b/pkgs/development/interpreters/python/hooks/python-output-dist-hook.sh
> @@ -3,7 +3,21 @@ echo "Sourcing python-catch-conflicts-hook.sh"
> [...]
> +The build contains no ./dist directory.
> +If this project is not setuptools-based, pass
> +
> +  format = "none";
> +
> +to buildPythonApplication/buildPythonPackage or another appropriate value as described here:
> +
> +  https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function

Case in point: That example does not use `format` either.
