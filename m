From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.priority: fix build, refactor package
Date: Thu, 23 Sep 2021 21:19:35 +0000
Message-ID: <138598.rc715163217@nixpkgs.nixlore.dev>
In-Reply-To: <138598.rc715161572@nixpkgs.nixlore.dev>
References: <138598@nixpkgs.nixlore.dev> <138598.rc715161572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138598#discussion_r715163217
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/priority/default.nix b/pkgs/development/python-modules/priority/default.nix
> @@ -1,28 +1,31 @@
> [...]
> +, hypothesis
> +, pytestCheckHook
> +}:
>  
>  buildPythonPackage rec {
>    pname = "priority";
>    version = "2.0.0";
> +  format = "setuptools";

I think we plan to move away from a default at some point, since more packages are going to be pyproject based.
