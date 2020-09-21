From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.yq: update, repackage as library, fix tests
Date: Mon, 21 Sep 2020 20:57:23 +0000
Message-ID: <98282.rc492341710@nixpkgs.nixlore.dev>
In-Reply-To: <98282.rc492266145@nixpkgs.nixlore.dev>
References: <98282@nixpkgs.nixlore.dev> <98282.rc492266145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98282#discussion_r492341710
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
> @@ -9,31 +10,40 @@
> [...]
> -   jq
> +   pkgs.jq
>     toml
>    ];
>  
> -  checkPhase = "pytest ./test/test.py";
> +  # tests fails if stdin is not a tty
> +  checkPhase = "echo | script -c 'pytest ./test/test.py'";

disgusting, but beautiful at the same time lol
