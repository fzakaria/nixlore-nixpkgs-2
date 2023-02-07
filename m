From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Tue, 07 Feb 2023 12:05:48 +0000
Message-ID: <215110.rc1098572809@nixpkgs.nixlore.dev>
In-Reply-To: <215110.rc1098563990@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.rc1098563990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1098572809
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
> @@ -65,75 +25,48 @@ in
> [...]
> -       machine.succeed(
> -           'cd ${pgadmin4SrcDir}/pgadmin4-${pkgs.pgadmin4.version}/web \
> -            && export FONTCONFIG_FILE=${pkgs.makeFontsConf { fontDirectories = [];}} \
> -            && sed -i \'s|builtins.SERVER_MODE = False|builtins.SERVER_MODE = True|\' regression/runtests.py \
> -            && python regression/runtests.py --pkg feature_tests'
> -       )
> +  testScript = ''
> +    start_all()

> And can we run the two tests in the same machine (given that they are unlikely to interfere with each other)

No, we cannot. They use the same port. We'd have to either stop the `pgadmin` service first and check that the port is free, or change the port of the service
