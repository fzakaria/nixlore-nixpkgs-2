From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: Add builtin support for browser source
Date: Fri, 02 Oct 2020 14:59:55 +0000
Message-ID: <99284.c702784395@nixpkgs.nixlore.dev>
In-Reply-To: <99284@nixpkgs.nixlore.dev>
References: <99284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99284#issuecomment-702784395
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I'll try it later tonight.

On Fri, Oct 2, 2020, at 16:24, Moritz Hedtke wrote:
>
>
> @Munksgaard <https://github.com/Munksgaard>
> Also I fixed the patchelf thing by using the following patch
>
> diff --git a/pkgs/applications/video/obs-studio/default.nix
> b/pkgs/applications/video/obs-studio/default.nix
> index 35c7ce93c6d..93eecae8d5c 100644
> --- a/pkgs/applications/video/obs-studio/default.nix
> +++ b/pkgs/applications/video/obs-studio/default.nix
> @@ -80,12 +80,13 @@ in mkDerivation rec {
>    postUnpack = ''
>      mkdir -p cef/Release cef/Resources cef/libcef_dll_wrapper/
>      for i in ${libcef}/share/cef/*; do
> -      ln -s $i cef/Release/
> -      ln -s $i cef/Resources/
> +      cp -r $i cef/Release/
> +      cp -r $i cef/Resources/
>      done
> -    ln -s ${libcef}/lib/libcef.so cef/Release/
> -    ln -s ${libcef}/lib/libcef_dll_wrapper.a cef/libcef_dll_wrapper/
> -    ln -s ${libcef}/include cef/
> +    cp -r ${libcef}/lib/libcef.so cef/Release/
> +    cp -r ${libcef}/lib/libcef_dll_wrapper.a cef/libcef_dll_wrapper/
> +    cp -r ${libcef}/include cef/
> +    ls -R cef
>    '';
>
>    # obs attempts to dlopen libobs-opengl, it fails unless we make sure
> I don't know if this is a proper fix but this works. I think the
> underlying issues is that obs-studio's findCEF.cmake is flawed.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/99284#issuecomment-702764095>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABYJVK3RD5E7SQPBOHBWITSIXPDVANCNFSM4SARAOGQ>.
>
