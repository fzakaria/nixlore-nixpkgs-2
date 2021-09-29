From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and aws-sam-cli's botocore
Date: Wed, 29 Sep 2021 07:42:23 +0000
Message-ID: <108516.c929922443@nixpkgs.nixlore.dev>
In-Reply-To: <108516@nixpkgs.nixlore.dev>
References: <108516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108516#issuecomment-929922443
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quickfix for me:
> 
> ```nix
> pkgs.writeScriptBin "aws" ''
>   #! /usr/bin/env nix-shell
>   #! nix-shell --pure -i bash -p awscli2
>   exec aws "$@"
> ''
> ```
I tried this while using aws-vault to assume roles, and got credentials errors, so I assume that aws-vault uses environment variables, which are blocked by `nix-shell --pure`. (Just as a warning to others because I wasted a few hours on this 😅)
