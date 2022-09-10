From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fetch Mix packages in buildPhase
Date: Sat, 10 Sep 2022 12:36:45 +0000
Message-ID: <190477.rc967646869@nixpkgs.nixlore.dev>
In-Reply-To: <190477.rc967645620@nixpkgs.nixlore.dev>
References: <190477@nixpkgs.nixlore.dev> <190477.rc967645620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190477#discussion_r967646869
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -41,11 +42,14 @@ stdenvNoCC.mkDerivation (attrs // {
>  
>    inherit patches;
>  
> -  dontBuild = true;
> +  buildPhase = ''
> +    runHoop preBuild

Indeed.
