From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 05 Oct 2022 08:40:02 +0000
Message-ID: <186975.rc987674854@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc985470983@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc985470983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r987674854
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
> @@ -354,7 +354,8 @@ def main():
>          image_json = {
>              "created": datetime.isoformat(created),
>              "architecture": conf["architecture"],
> -            "os": "linux",
> +            "variant": conf["variant"],
> +            "os": conf["os"],

> Ultimately, any system should be capable of streaming any image, because there's nothing system-specific about the streaming script

I completely agree! That's why I think like `streamLayeredImage` itself shouldn't come from `pkgsCross`, its contents should. This PR embeds the `os` and `variant` from `pkgsCross`. I think it means that where `streamLayeredImage` runs should also be the target.
