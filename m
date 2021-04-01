From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Thu, 01 Apr 2021 19:46:01 +0000
Message-ID: <118018.rc605904591@nixpkgs.nixlore.dev>
In-Reply-To: <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev> <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#discussion_r605904591
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -681,6 +681,38 @@ rec {
> [...]
> +      name=$(basename $item)
> +      mkdir inputs/$name
> +      tar -I pigz -xf $item -C inputs/$name
> +      repos+=(inputs/$name/repositories)
> +      manifests+=(inputs/$name/manifest.json)
> +    done
> +    # Copy all layers from input images to output image directory
> +    cp -R --no-clobber inputs/*/* image/

`mv` should be faster.
