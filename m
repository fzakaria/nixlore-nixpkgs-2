From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-machete: fix tests
Date: Wed, 22 Sep 2021 20:53:31 +0000
Message-ID: <138958.rc714303110@nixpkgs.nixlore.dev>
In-Reply-To: <138958.patch.240faba8b9ce@nixpkgs.nixlore.dev>
References: <138958@nixpkgs.nixlore.dev> <138958.patch.240faba8b9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138958#discussion_r714303110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
> @@ -16,10 +16,7 @@ buildPythonApplication rec {
>  
>    nativeBuildInputs = [ installShellFiles pbr ];
>  
> -  # TODO: Add missing check inputs (2019-11-22):
> -  # - stestr
> -  doCheck = false;
> -  checkInputs = [ flake8 mock pycodestyle pylint tox ];
> +  checkInputs = [ flake8 mock pycodestyle pylint stestr tox ];

Why do we need tox here? Also running linting tests does not add much. We want to run integration tests.
