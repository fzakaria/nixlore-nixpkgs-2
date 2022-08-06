From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Sat, 06 Aug 2022 04:24:24 +0000
Message-ID: <183051.rc939481063@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc939343418@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc939343418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r939481063
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -117,6 +123,8 @@ let
>      ] ++ lib.optionals cudaSupport [
>        cudatoolkit
>        cudnn
> +    ] ++ lib.optionals (!stdenv.isDarwin) [
> +      nsync
>      ];

This came from syncing with the tensorflow derivation (here: https://github.com/NixOS/nixpkgs/blob/3524da2f0ab911c9c65ac6fb34e87b9698a4e5fb/pkgs/development/python-modules/tensorflow/default.nix#L232-L234)
My thought was to leave the darwin-specific workarounds in place (even though the build is disabled for now) in case switching to the newer SDK fixes the remaining issues. I'm not really sure of the recommended practice in this situation, though -- happy to remove the gating if that seems preferable (and I guess we may end up doing it anyway if the SDK upgrade also fixes the `nsync` build on darwin).
