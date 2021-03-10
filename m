From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: image names with registry/ prefix
Date: Wed, 10 Mar 2021 17:27:10 +0000
Message-ID: <115793.rc591723022@nixpkgs.nixlore.dev>
In-Reply-To: <115793.patch.419a4fa59657@nixpkgs.nixlore.dev>
References: <115793@nixpkgs.nixlore.dev> <115793.patch.419a4fa59657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115793#discussion_r591723022
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -427,4 +427,18 @@ rec {
>        tag = "latest";
>        contents = [ pkgs.bash symlink ];
>      } // { passthru = { inherit symlink; }; };
> +
> +  # image with registry/ prefix
> +  prefixedImage = pkgs.dockerTools.buildImage {

Also added a test for `buildImage` while I was at it.
