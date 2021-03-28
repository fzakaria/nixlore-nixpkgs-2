From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carla: Fix NSM compatibility
Date: Sun, 28 Mar 2021 21:54:23 +0000
Message-ID: <117880.rc602938093@nixpkgs.nixlore.dev>
In-Reply-To: <117880.patch.aa3346e16441@nixpkgs.nixlore.dev>
References: <117880@nixpkgs.nixlore.dev> <117880.patch.aa3346e16441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117880#discussion_r602938093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -67,6 +67,11 @@ stdenv.mkDerivation rec {
>          --prefix PATH : "$program_PATH:${which}/bin" \
>          --set PYTHONNOUSERSITE true
>      done
> +
> +    # Hardcode --with-appname argument to `carla` since python wrapper is being wrapped again by QT wrapper.

Can we just avoid the double wrapping by giving the python wrapper the qtwrapper args?
