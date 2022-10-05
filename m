From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 05 Oct 2022 12:05:32 +0000
Message-ID: <186975.rc987844401@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc985470983@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc985470983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r987844401
X-GitHub-Login: roberth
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

@utdemir That is a sufficient solution, but I think it would be nice to have a system-independent interface between
 - image contents and config
 - deployment tools

By making it system-independent, details about where the deployment tool runs don't seep into the image expressions.

Until we have that, we should document your solution.
