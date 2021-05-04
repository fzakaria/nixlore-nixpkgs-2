From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli, docker-compose: add to python3Packages
Date: Tue, 04 May 2021 20:24:03 +0000
Message-ID: <121716.rc626080380@nixpkgs.nixlore.dev>
In-Reply-To: <121716.rc626042699@nixpkgs.nixlore.dev>
References: <121716@nixpkgs.nixlore.dev> <121716.rc626042699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121716#discussion_r626080380
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-sam-cli/default.nix b/pkgs/development/python-modules/aws-sam-cli/default.nix
> @@ -1,21 +1,36 @@
> [...]
> +, requests
> +, serverlessrepo
> +, tomlkit
> +, watchdog
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +buildPythonPackage rec {

Thanks for all the background info.

Certainly awscli looks difficult to package, and [awscli2 even more so](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/awscli2/default.nix#L3-L22), but maybe aws-sam-cli is a little better (?). It currently doesn't have anything pinned, only a few loosened requirements, and we already have many of its first-party dependencies (i.e. ones written by the AWS devs) in python-modules, like `aws-sam-translator`, `serverlessrepo`, and `aws-lambda-builders`, so I figured throwing in `aws-sam-cli` itself wouldn't be a very drastic change.

If things go south with later versions of `aws-sam-cli`, we could always move it back out of python-modules, right?
