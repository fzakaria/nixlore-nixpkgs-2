From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Mon, 03 Oct 2022 07:44:03 +0000
Message-ID: <186975.rc985470983@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.93dbd8fb2a8a@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.93dbd8fb2a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r985470983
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

So, I don't know much about cross compilation on nixpkgs, could you let me know if what I'm thinking there is correct?

`streamLayeredImage` is weird, as instead of resulting on a Docker image, it results in "an executable that emits a Docker image when run". In that case, it's similar to a compiler.

Using the terminology on [nix.dev](https://nix.dev/tutorials/cross-compilation):

> When compiling code, we can distinguish between the build platform, where the executable is built, and the host platform, where the compiled executable runs.
> ...
> The target platform is relevant to cases where you want to build a compiler binary. In such cases, you would build a compiler on the build platform, run it to compile code on the host platform, and run the final executable on the target platform.

So, in our case:

* `build` is the platform where we run the `nix-build` on
* `host` is the platform where `streamLayeredExecutable` runs
* `target` is the platform where the resulting Docker image will run on

It seems to me like this machinery is for the case where `host == target`. So, when I am on a `x86_64` machine, but want to produce Docker images that work on `armv7`, this is not what I want to use. Because if I run `pkgsCross.armv7l-hf-multiplatform.dockerTools.streamLayeredImage`, the `streamLayeredImage` executable that will emit the Docker image won't work on my computer. But I feel like this would the most common case of trying to use `streamLayeredImage` on a cross-platform way.

One thing I imagine that is more likely to be the correct one is to use `pkgs.dockerTools.streamLayaredImage`, but pass something like `{ command = pkgsCross.armv7blah.hello`; }` as a parameter, so the `streamLayeredImage` would be built&run on `x86_64`, but it will contain `armv7` executable. It would _almost_ work, but not really, as in that case `variant` and `os` in the Docker image manifest would point to `x86_64`.

So I feel like we do need an escape hatch to be able to pass `variant` and `os` to the Docker manifest. 

Am I right? Or in other words, what would I use with this PR, if I'm on a `x86_64` machine but want to get a Docker image that targets `armv7`?
