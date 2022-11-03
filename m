From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Thu, 03 Nov 2022 12:49:18 +0000
Message-ID: <186975.rc1012854435@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc985470983@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc985470983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r1012854435
X-GitHub-Login: DarkOnion0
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

@utdemir Sorry for being late, I'm a little bit busy these times. I've updated the doc according to your request (I've not yet committed my changes), but there is one part I'm not sure to fully understand in your problem.

> So, when I am on a x86_64 machine, but want to produce Docker images that work on armv7, this is not what I want to use. Because if I run pkgsCross.armv7l-hf-multiplatform.dockerTools.streamLayeredImage, the streamLayeredImage executable that will emit the Docker image won't work on my computer

Despite what you claimed, I'm able to build and run the executable emitted by `streamLayeredImage` on my x86_64 computer, using `pkgs.pkgsCross.aarch64-multiplatform` to build and fetch the executable / docker image and then copy and successfully run the produced image on my PI4. Since the line you commented (down below) don't restrict the platforms it should be runs on (at least if I'm right). They are just being used to create the manifest config file for the image.

https://github.com/NixOS/nixpkgs/blob/84cf42812e82cc2d8879a45bfba9e62a1f74dc00/pkgs/build-support/docker/stream_layered_image.py#L354-L358

Custom file used for testing
```nix
{ pkgs, ... }:

pkgs.pkgsCross.aarch64-multiplatform.dockerTools.streamLayeredImage {
  name = "test";
  tag = "0.0.1";
  contents = [ pkgs.pkgsCross.aarch64-multiplatform.hello ];

  created = "now";

  fromImage = pkgs.pkgsCross.aarch64-multiplatform.dockerTools.pullImage {
    imageName = "docker.io/library/busybox";
    imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
    sha256 = "sha256-BjGm4uS98GhigVhtgEMJ4qMayqek/+cMSrCz3F2J4UQ=";
    finalImageName = "docker.io/library/busybox";
    finalImageTag = "stable-uclibc";
  };

  config = {
    WorkingDir = "/";

    Entrypoint = [ "/bin/hello" ];
  };
}
```
