From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: ensure gsetting schema is available
Date: Tue, 02 Aug 2022 15:38:08 +0000
Message-ID: <183969.rc935748073@nixpkgs.nixlore.dev>
In-Reply-To: <183969.rc934939048@nixpkgs.nixlore.dev>
References: <183969@nixpkgs.nixlore.dev> <183969.rc934939048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183969#discussion_r935748073
X-GitHub-Login: Shawn8901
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

okay, the `wrapGAppsHook` fills the `gappsWrapperArgsHook` in preFixup, which is the reason, that the args are unset when using them in `installPhase`. 
So i moved the `makeWrapper` call to a phase after that (its mostly done in fixup or postFixup), in my case i opted for fixupPhase.

Hopefully thats okay, if its not, please let me know.
