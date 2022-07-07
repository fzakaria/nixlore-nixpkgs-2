From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: fix build on aarch64-darwin
Date: Thu, 07 Jul 2022 08:26:52 +0000
Message-ID: <180450.rc915602984@nixpkgs.nixlore.dev>
In-Reply-To: <180450.patch.a64e151d26c7@nixpkgs.nixlore.dev>
References: <180450@nixpkgs.nixlore.dev> <180450.patch.a64e151d26c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180450#discussion_r915602984
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/lp_solve/default.nix b/pkgs/applications/science/math/lp_solve/default.nix
> @@ -13,20 +18,24 @@ stdenv.mkDerivation rec {
> [...]
> -    (cd lp_solve  && bash -x -e ${ccc})
> +      (cd lpsolve55 && bash -x -e ${ccc})
> +      (cd lp_solve  && bash -x -e ${ccc})
>  
> -    runHook postBuild
> -  '';
> +      runHook postBuild
> +    '';

God I hate that nixpkgs-fmt reindents blocks with `let` like this.
