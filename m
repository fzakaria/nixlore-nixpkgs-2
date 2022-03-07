From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Mon, 07 Mar 2022 11:23:06 +0000
Message-ID: <162538.rc820612748@nixpkgs.nixlore.dev>
In-Reply-To: <162538.r901553976@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.r901553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r820612748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic-testing/default.nix b/pkgs/development/python-modules/sanic-testing/default.nix
> @@ -35,18 +34,19 @@ buildPythonPackage rec {
> [...]
> -  # to prevent infinite recursion.  In that case we skip running
> -  # the package at all.
> -  doCheck = sanic != null;
> -  dontUsePythonImportsCheck = sanic == null;
> +  # check in passthru.tests.pytest to escape infinite recursion with sanic
> +  doCheck = false;
> +  doInstallCheck = false;
> +  dontUsePythonImportsCheck = true;

I don't think we need this line if pythonImportsCheck is not set.
