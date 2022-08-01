From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: ensure gsetting schema is available
Date: Mon, 01 Aug 2022 21:37:24 +0000
Message-ID: <183969.rc934939048@nixpkgs.nixlore.dev>
In-Reply-To: <183969.patch.7d933d4c347e@nixpkgs.nixlore.dev>
References: <183969@nixpkgs.nixlore.dev> <183969.patch.7d933d4c347e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183969#discussion_r934939048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jameica/default.nix b/pkgs/applications/office/jameica/default.nix
> @@ -35,13 +35,17 @@ stdenv.mkDerivation rec {
> [...]
>    # there is also a build.gradle, but it only seems to be used to vendor 3rd party libraries
>    # and is not able to build the application itself
>    buildPhase = ''
>      (cd build; ant -Dsystem.version=${version} init compile jar)
>    '';
>  
>    installPhase = ''
> +    gappsWrapperArgsHook

That is strange. Normally we don't need to run this. Are we missing some runHook's? If so please add them instead.
