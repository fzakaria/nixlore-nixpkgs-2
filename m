From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carla: Fix NSM compatibility
Date: Mon, 29 Mar 2021 07:56:56 +0000
Message-ID: <117880.rc603083200@nixpkgs.nixlore.dev>
In-Reply-To: <117880.rc602938093@nixpkgs.nixlore.dev>
References: <117880@nixpkgs.nixlore.dev> <117880.rc602938093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117880#discussion_r603083200
X-GitHub-Login: tobiasBora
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

I guess that what is important for carla is that `$0` must be the name of an executable file available in your path that points to carla. So if a user wants to rename the file to `mycarla` instead, the code would still work with `$0` while it would be broken with `carla`... and carla did not expect nix to kill this feature.

Concerning the copy of the wrapper code inside carla file directly, I'd guess it will be harder to maintain indeed... It may be a good idea to include wrappers directly inside the `bash` script when possible, instead of adding a level of wrapping, but I guess it should be done by the wrapper code directly, not manually... So it may be an independent problem to raise to Nix community.
