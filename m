From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 09 Dec 2022 22:16:25 +0000
Message-ID: <205351.rc1044881105@nixpkgs.nixlore.dev>
In-Reply-To: <205351.rc1044823931@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.rc1044823931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1044881105
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -2,21 +2,22 @@
> [...]
>    # as well as statically linked .a files.  However, CUDNN is quite large
>    # (multiple gigabytes), so you can save some space in your nix store by
>    # removing the statically linked libraries if you are not using them.
>    #
>    # Setting this to true removes the statically linked .a files.
>    # Setting this to false keeps these statically linked .a files.
> -  removeStatic ? false
> +  removeStatic ? config.cudaRemoveStatic or false

This is presently the only place where the feature is available, but I do not expect it to stay this way.  It is not unique to CuDNN.  There are also static libraries built in other parts of CUDA (e.g., cudatoolkit) and it is my hope that maintainers of those packages adopt a common approach flag alongside the other ongoing cleanups.
