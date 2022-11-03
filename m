From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Thu, 03 Nov 2022 21:52:41 +0000
Message-ID: <186975.rc1013430793@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc985470983@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc985470983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r1013430793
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

>Despite what you claimed, I'm able to build and run the executable emitted by streamLayeredImage on my x86_64 computer, using pkgs.pkgsCross.aarch64-multiplatform to build and fetch the executable / docker image and then copy and successfully run the produced image on my PI4.

>  Since the line you commented (down below) don't restrict the platforms it should be runs on (at least if I'm right)

Perfect, if this works, I am happy!

My intuition (which is admittedly not great for cross-platform stuff) that the `streamLayeredImage` executable from `pkgsCross.someOtherPlatform` would only work on `someOtherPlatform`. If it works as you described, ignore my comment!
