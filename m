From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Tue, 04 Oct 2022 15:15:42 +0000
Message-ID: <186975.rc987012227@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc985470983@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc985470983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r987012227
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

Thanks @utdemir for raising this usability problem.

`target` is a bit of an antipattern that's only necessary for compilers that need to be pre-configured for their specific target. This shouldn't be necessary. Similarly, I think that going to a triple for docker is a bit too much.
Ultimately, any `system` should be capable of streaming any image, because there's nothing system-specific about the streaming script. So instead of returning an executable script that needs a specific platform to run, we could return a data-only specification of the image, which can then be streamed by a tool on any platform. This tool should probably be https://github.com/nlewo/nix2container. Its data format (https://github.com/nlewo/nix2container/blob/master/types/types.go) would become a public interface, so we may have to manage expectations.

I suppose until then we could advise to use two instances of `pkgs` and `pkgs.dockerTools`; one for pulling and building, and one for producing image streaming scripts.

Alternatively, `buildLayeredImage` should "just work" for cross, even before this PR, so switching to that could be a workaround.
