From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jenkinsapi: fix build
Date: Sun, 28 Jun 2020 06:05:57 +0000
Message-ID: <91673.rc446605650@nixpkgs.nixlore.dev>
In-Reply-To: <91673.patch.5d15b000eafb@nixpkgs.nixlore.dev>
References: <91673@nixpkgs.nixlore.dev> <91673.patch.5d15b000eafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91673#discussion_r446605650
X-GitHub-Login: jonringer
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

looks like they use pytest as the test runner
```suggestion
  checkInputs = [ mock pycodestyle pylint pytest pytest-mock requests-kerberos toml ];
```
unittest2 may still be needed for python2
