From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 12:34:15 +0000
Message-ID: <237648.rc1229540457@nixpkgs.nixlore.dev>
In-Reply-To: <237648.patch.9114a2593e9f@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.patch.9114a2593e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1229540457
X-GitHub-Login: SuperSandro2000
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

```suggestion
        additionalFlags = fBuildAttrs.bazelRunFlags ++ [ "--jobs" "$NIX_BUILD_CORES" ];
```
