From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.tensorflow: 1.15.2 -> 1.15.4
Date: Sun, 27 Sep 2020 18:23:14 +0000
Message-ID: <98921.rc495600388@nixpkgs.nixlore.dev>
In-Reply-To: <98921.patch.1f275c0d1387@nixpkgs.nixlore.dev>
References: <98921@nixpkgs.nixlore.dev> <98921.patch.1f275c0d1387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98921#discussion_r495600388
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/1/default.nix b/pkgs/development/python-modules/tensorflow/1/default.nix
> @@ -255,6 +255,9 @@ let
>        # include security vulnerabilities. So we make it optional.
>        # https://github.com/tensorflow/tensorflow/issues/20280#issuecomment-400230560
>        sed -i '/tensorboard >=/d' tensorflow/tools/pip_package/setup.py
> +
> +      substituteInPlace tensorflow/tools/pip_package/setup.py \
> +        --replace "numpy >= 1.16.0, < 1.19.0" "numpy >= 1.16.0"

there is an abi breakage with numpy 1.19. Not sure what we should do about it in nixpkgs
