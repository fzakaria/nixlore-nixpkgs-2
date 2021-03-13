From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Sat, 13 Mar 2021 03:54:41 +0000
Message-ID: <115857.rc593554815@nixpkgs.nixlore.dev>
In-Reply-To: <115857.patch.aae858818291@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev> <115857.patch.aae858818291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#discussion_r593554815
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
> @@ -130,6 +132,51 @@ def extract(self):
> [...]
> +    mtime: 'mtime' of the added layer tarballs.
> +    """
> +    if from_image is None:
> +        print("No 'fromImage' provided", file=sys.stderr)
> +        return []
> +
> +    with tempfile.TemporaryDirectory() as base_layers:
> +        tarfile.open(from_image).extractall(base_layers)

Is there a way to do this without dumping the contents of `from_image` to the disk? I don't this `streamLayeredImage` should use the disk at all.

I think we can first read `manifest.json` directly from the tarball without extracing, then we can stream the layers from the tarball directly to the output. This should make extracting the input to a temporary directory unnecessary.
