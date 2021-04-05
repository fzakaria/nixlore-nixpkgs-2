From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Mon, 05 Apr 2021 07:26:45 +0000
Message-ID: <118018.rc606959485@nixpkgs.nixlore.dev>
In-Reply-To: <118018.rc605904591@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev> <118018.rc605904591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#discussion_r606959485
X-GitHub-Login: considerate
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

I did this initially but opted for `cp` since `mv` requires changing the permissions of the source images.
