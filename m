From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spleeter: init at 2.2.2
Date: Sun, 08 Aug 2021 00:01:53 +0000
Message-ID: <133039.rc684691987@nixpkgs.nixlore.dev>
In-Reply-To: <133039.rc684691280@nixpkgs.nixlore.dev>
References: <133039@nixpkgs.nixlore.dev> <133039.rc684691280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133039#discussion_r684691987
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spleeter/default.nix b/pkgs/development/python-modules/spleeter/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    tensorflow
> +    typer
> +  ];
> +
> +  checkInputs = [ pytestCheckHook pytest-forked ffmpeg ];
> +  preCheck = let
> +    model2Stems = fetchurl {
> +      url = "https://github.com/deezer/spleeter/releases/download/v1.4.0/2stems.tar.gz";

This is the latest available version of the models, and actually the latest "github release". The authors have been updating the source without doing github releases or even tagging the releases in github which isn't that helpful.

That said, the authors seem to have an interest in keeping old versions available as spleeter is apparently used as a "baseline" in academic papers for better algorithms and they take repeatability seriously.
