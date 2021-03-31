From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Wed, 31 Mar 2021 01:42:10 +0000
Message-ID: <118018.rc604537519@nixpkgs.nixlore.dev>
In-Reply-To: <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev> <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#discussion_r604537519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -681,6 +681,39 @@ rec {
> [...]
> +  # tarball with load the images into the docker daemon.
> +  mergeImages = images: runCommand "merge-docker-images"
> +    {
> +      inherit images;
> +      nativeBuildInputs = [ pigz jq ];
> +    } ''
> +    mkdir inputs
> +    mkdir image

```suggestion
    mkdir inputs image
```
