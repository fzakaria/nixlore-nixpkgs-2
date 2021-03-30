From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Tue, 30 Mar 2021 08:03:58 +0000
Message-ID: <118018.rc603871991@nixpkgs.nixlore.dev>
In-Reply-To: <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev> <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#discussion_r603871991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -681,6 +681,39 @@ rec {
> [...]
> +    # Merge repositories objects (image:tag -> hash)
> +    jq -s add a/repositories b/repositories > repositories
> +    # Merge docker images manifests ([image])
> +    jq -s add a/manifest.json b/manifest.json > manifest.json
> +    # Move layers from a to output directory
> +    mv --no-clobber a/* image/
> +    # Move layers from b to output directory
> +    mv --no-clobber b/* image/

```suggestion
    # Move layers to output directory
    mv --no-clobber a/* image/
    mv --no-clobber b/* image/
```
