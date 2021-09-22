From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-machete: fix tests
Date: Wed, 22 Sep 2021 21:36:18 +0000
Message-ID: <138958.rc714328710@nixpkgs.nixlore.dev>
In-Reply-To: <138958.rc714303110@nixpkgs.nixlore.dev>
References: <138958@nixpkgs.nixlore.dev> <138958.rc714303110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138958#discussion_r714328710
X-GitHub-Login: superherointj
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

@figsoda Are you going to make the change in a new PR? How does this work? Also add on checkPhase, `stestr run`. I forgot to test this. This PR was part of openstack PR that wasn't merged. Wanted to keep the positive changes. But then, I didn't put too much thought into this package, mostly that `stestr` was missing, and is now available.
