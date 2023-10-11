From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add extraPackages to streamNixShellImage
Date: Wed, 11 Oct 2023 20:11:25 +0000
Message-ID: <260064.rc1355718324@nixpkgs.nixlore.dev>
In-Reply-To: <260064.rc1352057475@nixpkgs.nixlore.dev>
References: <260064@nixpkgs.nixlore.dev> <260064.rc1352057475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260064#discussion_r1355718324
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1072,6 +1072,8 @@ rec {
>        command ? null
>      , # Same as `command`, but runs the command in a non-interactive shell instead. See `--run` in `man nix-shell`
>        run ? null
> +    , # Additional packages to add to the image, these will also be hardcoded into the exposed PATH
> +      extraPackages ? []

Do you really depend on the `nix-shell` like behavior then? Because if not, you could use a different docker builder like [`buildLayeredImage`](https://nixos.org/manual/nixpkgs/unstable/#ssec-pkgs-dockerTools-buildLayeredImage) instead, that allows you to set everything, including env vars
