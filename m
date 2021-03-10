From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Wed, 10 Mar 2021 00:27:10 +0000
Message-ID: <112477.rc590861079@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc590469140@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc590469140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r590861079
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -29,6 +38,8 @@ stdenvNoCC.mkDerivation ({
>  
>    installPhase = ''
>      mix deps.get --only ${mixEnv}
> +    find $TEMPDIR/deps -type d -name ".git" -print0 | xargs -0 -I {} rm -rf "{}"

Would you mind uploading a nix file of your build. I'm curious to try the error and a fix locally.
