From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r128gain: add unfree derivation to download test files
Date: Tue, 11 May 2021 16:29:44 +0000
Message-ID: <120788.rc630341112@nixpkgs.nixlore.dev>
In-Reply-To: <120788.rc629749859@nixpkgs.nixlore.dev>
References: <120788@nixpkgs.nixlore.dev> <120788.rc629749859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120788#discussion_r630341112
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/r128gain/default.nix b/pkgs/applications/audio/r128gain/default.nix
> @@ -29,9 +31,11 @@ python3Packages.buildPythonApplication rec {
> [...]
>    checkInputs = with python3Packages; [ requests sox ];
>  
> -  # Testing downloads media files for testing, which requires the
> -  # sandbox to be disabled.
> -  doCheck = false;
> +  # Testing downloads unredistributable media files for testing,
> +  # so it's not done by default, but an easy escape hatch is
> +  # provided .

I decided to rephrase that comment instead to hint at what is needed to run the tests.
