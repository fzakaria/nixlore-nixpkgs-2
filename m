From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Tue, 11 Aug 2020 15:23:06 +0000
Message-ID: <95098.rc468665862@nixpkgs.nixlore.dev>
In-Reply-To: <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r468665862
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +   patchShebangs autogen.sh
> +   substituteInPlace autogen.sh \
> +     --replace "which" "${pkgs.which}/bin/which"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    ./autogen.sh

Add `autoreconfHook` to `nativeBuildInputs`. This will automatically do the autoconf/automake dance. You could then probably also do with the standard configure, build, and perhaps install phases.
