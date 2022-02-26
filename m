From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo: fix cross compilation
Date: Sat, 26 Feb 2022 14:45:43 +0000
Message-ID: <161936.rc815317939@nixpkgs.nixlore.dev>
In-Reply-To: <161936.patch.a1814910da71@nixpkgs.nixlore.dev>
References: <161936@nixpkgs.nixlore.dev> <161936.patch.a1814910da71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161936#discussion_r815317939
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argo/default.nix b/pkgs/applications/networking/cluster/argo/default.nix
> @@ -54,7 +54,10 @@ buildGoModule rec {
>  
>    postInstall = ''
>      for shell in bash zsh; do
> -      $out/bin/argo completion $shell > argo.$shell
> +      ${if (stdenv.buildPlatform == stdenv.hostPlatform)
> +        then "$out/bin/argo"
> +        else "${pkgsBuildBuild.argo}/bin/argo"

Can't we always use the "cross" code path here?
