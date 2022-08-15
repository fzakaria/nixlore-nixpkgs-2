From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dino: add tests
Date: Mon, 15 Aug 2022 20:00:30 +0000
Message-ID: <185173.rc946080078@nixpkgs.nixlore.dev>
In-Reply-To: <185173.patch.301f549df961@nixpkgs.nixlore.dev>
References: <185173@nixpkgs.nixlore.dev> <185173.patch.301f549df961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185173#discussion_r946080078
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -73,6 +73,17 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  cmakeFlags = ["-DBUILD_TESTS=yes"];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    runHook preCheck
> +    set -e

I am pretty sure this is already set by the stdenv, so no need to have it here.
