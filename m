From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Tue, 30 Mar 2021 08:05:02 +0000
Message-ID: <118018.rc603872621@nixpkgs.nixlore.dev>
In-Reply-To: <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev> <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#discussion_r603872621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -681,6 +681,39 @@ rec {
> [...]
> +    # Move layers from a to output directory
> +    mv --no-clobber a/* image/
> +    # Move layers from b to output directory
> +    mv --no-clobber b/* image/
> +    # Move merged repositories object to output directory
> +    mv repositories image/repositories
> +    # Move merged manifest list to output directory
> +    mv manifest.json image/manifest.json

```suggestion
    # Move merged repositories object and manifest list to output directory
    mv repositories image/repositories
    mv manifest.json image/manifest.json
```
