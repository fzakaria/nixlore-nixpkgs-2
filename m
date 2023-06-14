From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 19:40:10 +0000
Message-ID: <237648.rc1230083947@nixpkgs.nixlore.dev>
In-Reply-To: <237648.rc1229539981@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.rc1229539981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1230083947
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -262,6 +270,15 @@ stdenv.mkDerivation (fBuildAttrs // {
> [...]
>        }
>      }
> +    ${
> +      bazelCmd {
> +        cmd = "run";
> +        additionalFlags = fBuildAttrs.bazelRunFlags ++ ["--jobs" "$NIX_BUILD_CORES"];
> +        # Bazel run only accepts a single target, but `bazelCmd` expects `targets` to be a list.
> +        targets = if fBuildAttrs.bazelRunTarget == null then [] else [fBuildAttrs.bazelRunTarget];

done in https://github.com/NixOS/nixpkgs/pull/237648/commits/9114a2593e9f7a5f215a8692e7f73df903b0e133
