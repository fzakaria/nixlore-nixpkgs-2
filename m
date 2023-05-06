From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix missing gsettings-schemas dependency
Date: Sat, 06 May 2023 23:58:03 +0000
Message-ID: <230375.rc1186760832@nixpkgs.nixlore.dev>
In-Reply-To: <230375.patch.42f56362b049@nixpkgs.nixlore.dev>
References: <230375@nixpkgs.nixlore.dev> <230375.patch.42f56362b049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230375#discussion_r1186760832
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -234,6 +235,12 @@ in buildFHSEnv rec {
> [...]
>      # [1] <https://github.com/libsdl-org/SDL/commit/8e2746cfb6e1f1a1da5088241a1440fd2535e321>
>      export SDL_JOYSTICK_DISABLE_UDEV=1
> +
> +    # Following XDG spec [1], XDG_DATA_DIRS should default to "/usr/local/share:/usr/share".
> +    # In nix, it is commonly set without containing these values, so we add them as fallback.
> +    #
> +    # [1] <https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html>
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}/usr/local/share:/usr/share

[BuildFHSEnv](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix#L76-L77) extending `XDG_DATA_DIRS` and [fhs-environments docs](https://github.com/NixOS/nixpkgs/blob/master/doc/builders/special/fhs-environments.section.md) on the [last line](https://github.com/NixOS/nixpkgs/blob/master/doc/builders/special/fhs-environments.section.md?plain=1#L49) suggesting it handles `gsettings` might mean the right place to have this is in the fhsenv code instead.
