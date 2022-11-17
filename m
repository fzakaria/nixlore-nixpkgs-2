From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: 1.18.3 -> 1.20.0
Date: Thu, 17 Nov 2022 22:50:59 +0000
Message-ID: <200554.rc1025814138@nixpkgs.nixlore.dev>
In-Reply-To: <200554.patch.8819f6338b66@nixpkgs.nixlore.dev>
References: <200554@nixpkgs.nixlore.dev> <200554.patch.8819f6338b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200554#discussion_r1025814138
X-GitHub-Login: SuperSandro2000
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

Can't we do this when generating the lock file?
