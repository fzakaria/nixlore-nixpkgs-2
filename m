From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: fix regression if no setuptools is used
Date: Mon, 17 Oct 2022 08:10:09 +0000
Message-ID: <195055.rc996736613@nixpkgs.nixlore.dev>
In-Reply-To: <195055.rc990659557@nixpkgs.nixlore.dev>
References: <195055@nixpkgs.nixlore.dev> <195055.rc990659557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195055#discussion_r996736613
X-GitHub-Login: Mic92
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

The parameter and potential values is explained in this section. Improving the manual is orthogonal to this PR and I want to avoid doing this in a mass-rebuilding PR.
