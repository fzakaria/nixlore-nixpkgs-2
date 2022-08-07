From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Sun, 07 Aug 2022 20:08:19 +0000
Message-ID: <181171.rc939716553@nixpkgs.nixlore.dev>
In-Reply-To: <181171.patch.e30465104b94@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev> <181171.patch.e30465104b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r939716553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
> @@ -55,7 +55,8 @@ stdenv.mkDerivation rec {
>        patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
>        wrapProgram $f \
>          "''${gappsWrapperArgs[@]}" \
> -        --prefix PATH : "${lib.makeBinPath [ xdg-utils ffmpeg ]}" \
> +        --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}" \
> +        --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \

It is not obvious why one package is prefixed and one is suffixed.
