From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Mon, 22 Mar 2021 12:09:49 +0000
Message-ID: <115857.rc598659070@nixpkgs.nixlore.dev>
In-Reply-To: <115857.rc598573699@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev> <115857.rc598573699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#discussion_r598659070
X-GitHub-Login: lbpdt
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

Good point - added that behavior & a test for it in 90bedc7
