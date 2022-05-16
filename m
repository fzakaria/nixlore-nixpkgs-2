From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Mon, 16 May 2022 08:10:56 +0000
Message-ID: <173218.rc873442029@nixpkgs.nixlore.dev>
In-Reply-To: <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev> <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#discussion_r873442029
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
> @@ -10,23 +10,26 @@
>  , unzip
>  , pkg-config
>  , sqlite
> -, libpqxx_6
> -, top-git
> +, libpqxx
> +, gitAndTools

gitAndTools is a deprecated collection of aliases, we should be using `top-git` from the top level:
```
$ nix-instantiate --arg config '{allowAliases=false;}' -A hydra_unstable
error: Function called without required argument "gitAndTools" at /home/linus/nixpkgs/master/pkgs/development/tools/misc/hydra/unstable.nix:14
```
