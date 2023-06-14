From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 19:19:42 +0000
Message-ID: <237648.rc1230065772@nixpkgs.nixlore.dev>
In-Reply-To: <237648.rc1229540457@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.rc1229540457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1230065772
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -262,6 +270,15 @@ stdenv.mkDerivation (fBuildAttrs // {
>          targets = fBuildAttrs.bazelTargets;
>        }
>      }
> +    ${
> +      bazelCmd {
> +        cmd = "run";
> +        additionalFlags = fBuildAttrs.bazelRunFlags ++ ["--jobs" "$NIX_BUILD_CORES"];

I agree that the with-spaces formatting is preferable, but in this case I was intentionally following the formatting as is used in the rest of this file, esp in the lines immediately preceding this block

I'd be happy proceeding with either version
