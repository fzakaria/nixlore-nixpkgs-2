From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: fix a bunch of broken packages
Date: Wed, 03 Jun 2020 08:43:06 +0000
Message-ID: <89376.rc434405624@nixpkgs.nixlore.dev>
In-Reply-To: <89376.rc434373334@nixpkgs.nixlore.dev>
References: <89376@nixpkgs.nixlore.dev> <89376.rc434373334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89376#discussion_r434405624
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
> @@ -32,12 +32,17 @@ python3Packages.buildPythonApplication rec {
>      webtest
>    ] ++ stdenv.lib.optionals isPy27 [ mock ];
>  
> -  # test_genconfig.py needs devpi-server on PATH
>    # root_passwd_hash tries to write to store
> +  # TestMirrorIndexThings tries to write to /var through ngnix
> +  # nginx tests try to write to /var

"kind of", haha. i am still trying to build your PR with `nix-review`, it takes some time
