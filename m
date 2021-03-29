From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carla: Fix NSM compatibility
Date: Mon, 29 Mar 2021 07:42:51 +0000
Message-ID: <117880.rc603074575@nixpkgs.nixlore.dev>
In-Reply-To: <117880.rc602938093@nixpkgs.nixlore.dev>
References: <117880@nixpkgs.nixlore.dev> <117880.rc602938093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117880#discussion_r603074575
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

Are we sure that the file `.carla-wrapper` is not coming from Carla directly? I can't find any reference to `--with-appname` in the nixpkgs repository, but [this file](https://github.com/falkTX/Carla/blob/main/data/carla) from carla's repo is nearly exactly our `.carla-wrapper` file. I'm the feeling that the python wrapper only adds some text on top of the `.py` files, and therefore the qtwrapper is the only function that actually creates a new file and move the old carla file. I may be wrong, but if you have more information I would be curious to know.
