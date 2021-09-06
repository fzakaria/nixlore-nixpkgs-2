From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: fix tests
Date: Mon, 06 Sep 2021 11:54:10 +0000
Message-ID: <135912.rc702842723@nixpkgs.nixlore.dev>
In-Reply-To: <135912.rc697771267@nixpkgs.nixlore.dev>
References: <135912@nixpkgs.nixlore.dev> <135912.rc697771267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135912#discussion_r702842723
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -13,16 +13,24 @@ buildGoModule rec {
> [...]
>      "-X github.com/open-policy-agent/conftest/internal/commands.version=${version}"
>    ];
>  
> +  HOME = "$TMPDIR";
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/conftest --version | grep ${version} > /dev/null

Change the variable scope as in what? I'm sorry but I did not understand.
I have no change in mind. If there is one to be done, let me know. Thanks.
