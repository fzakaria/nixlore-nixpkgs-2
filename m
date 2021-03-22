From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Mon, 22 Mar 2021 10:02:51 +0000
Message-ID: <115857.rc598573699@nixpkgs.nixlore.dev>
In-Reply-To: <115857.patch.aae858818291@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev> <115857.patch.aae858818291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#discussion_r598573699
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
> @@ -130,6 +131,45 @@ def extract(self):
> [...]
> +
> +    manifest_json_tarinfo = base_tar.getmember("manifest.json")
> +    with base_tar.extractfile(manifest_json_tarinfo) as f:
> +        manifest_json = json.load(f)
> +
> +    config_tarinfo = base_tar.getmember(manifest_json[0]["Config"])
> +    with base_tar.extractfile(config_tarinfo) as f:
> +        config = json.load(f)

In `buildImage`, the environment in the base image is preserved. https://github.com/NixOS/nixpkgs/blob/810d22fb35287e14125470e3b917b90488ae5ed5/pkgs/build-support/docker/default.nix#L650

`fromImage` should behave the same in `buildLayeredImage`.
