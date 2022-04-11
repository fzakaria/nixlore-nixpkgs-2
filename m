From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: add python3Packages.wandb dependency
Date: Mon, 11 Apr 2022 18:59:22 +0000
Message-ID: <165158.rc847643744@nixpkgs.nixlore.dev>
In-Reply-To: <165158.patch.b0c31dc06f79@nixpkgs.nixlore.dev>
References: <165158@nixpkgs.nixlore.dev> <165158.patch.b0c31dc06f79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165158#discussion_r847643744
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -114,6 +114,10 @@ buildPythonPackage rec {
>      "tests/test_tables.py"
>    ];
>  
> +  # Disable test that fails on darwin due to issue with python3Packages.psutil:
> +  # https://github.com/giampaolo/psutil/issues/1219
> +  disabledTests = lib.optional stdenv.isDarwin "test_tpu_system_stats";

In hindsight, I kinda wish we went with `lib.optionals` instead (https://discourse.nixos.org/t/lib-optional-considered-harmful/7081), but it's really not a big deal.
