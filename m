From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jenkinsapi: fix build
Date: Sun, 28 Jun 2020 11:58:12 +0000
Message-ID: <91673.rc446641516@nixpkgs.nixlore.dev>
In-Reply-To: <91673.rc446605650@nixpkgs.nixlore.dev>
References: <91673@nixpkgs.nixlore.dev> <91673.rc446605650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91673#discussion_r446641516
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
> @@ -19,14 +24,19 @@ buildPythonPackage rec {
>    };
>  
>    propagatedBuildInputs = [ pytz requests ];
> -  buildInputs = [ coverage mock nose unittest2 ];
> +  checkInputs = [ mock nose unittest2 pycodestyle pylint pytest pytest-mock requests-kerberos toml ];

yup,
```
nix-env -iA unstable.python27Packages.pylint
replacing old 'python2.7-pylint-1.9.5'
installing 'python2.7-pylint-1.9.5'
error: pyenchant-3.1.1 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
https://github.com/NixOS/nixpkgs/pull/91721
