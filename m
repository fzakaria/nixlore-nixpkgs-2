From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Mon, 05 Apr 2021 07:37:31 +0000
Message-ID: <118018.rc606963525@nixpkgs.nixlore.dev>
In-Reply-To: <118018.rc605912436@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev> <118018.rc605912436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#discussion_r606963525
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -681,6 +681,38 @@ rec {
> [...]
> +    # Merge repositories objects and manifests
> +    jq -s add "''${repos[@]}" > repositories
> +    jq -s add "''${manifests[@]}" > manifest.json
> +    # Replace output image repositories and manifest with merged versions
> +    mv repositories image/repositories
> +    mv manifest.json image/manifest.json
> +    # Create tarball and gzip
> +    tar -C image --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --xform s:'^./':: -c . | pigz -nT > $out

I don't really understand all the implications of permissions and the `--xform` flag. I simply copied how it was done in the `buildImage` command. I'll try to do this in a `fakeroot` and keep the modification times from the source images.
