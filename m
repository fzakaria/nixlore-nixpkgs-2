From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Wed, 14 Jun 2023 12:42:59 +0000
Message-ID: <227145.rc1229554587@nixpkgs.nixlore.dev>
In-Reply-To: <227145.patch.263a816ac719@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.patch.263a816ac719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1229554587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -134,7 +141,15 @@ stdenv.mkDerivation (fBuildAttrs // {
> [...]
>        }
> -
> +      ${
> +        bazelCmd {
> +          cmd = "run";
> +          additionalFlags = fBuildAttrs.bazelRunFlags ++ ["--jobs" "$NIX_BUILD_CORES"];
> +          # Bazel run only accepts a single target, but `bazelCmd` expects `targets` to be a list.
> +          targets = if fBuildAttrs.bazelRunTarget == null then [] else [fBuildAttrs.bazelRunTarget];

```suggestion
          targets = lib.optional (fBuildAttrs.bazelRunTarget != null) fBuildAttrs.bazelRunTarget;
```
