From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: 1.18.3 -> 1.20.0
Date: Thu, 17 Nov 2022 22:58:53 +0000
Message-ID: <200554.rc1025819811@nixpkgs.nixlore.dev>
In-Reply-To: <200554.rc1025814138@nixpkgs.nixlore.dev>
References: <200554@nixpkgs.nixlore.dev> <200554.rc1025814138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200554#discussion_r1025819811
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -33,14 +30,19 @@ nodeComposition.package.override rec {
> [...]
> +  installPhase = ''
> +    runHook preInstall
>  
> -  postInstall = ''
> -    # build assets
> -    npm run build
> +    # prune unused deps
> +    npm prune --omit dev $npmFlags

No because then the dev dependencies wouldn't be available for the build step and they are required to generate the server assets and such
