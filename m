From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Fri, 23 Sep 2022 20:53:21 +0000
Message-ID: <192639.rc979057086@nixpkgs.nixlore.dev>
In-Reply-To: <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r979057086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -97,7 +146,8 @@ in stdenv.mkDerivation (fBuildAttrs // {
>          --loading_phase_threads=1 \
>          $bazelFlags \
>          $bazelFetchFlags \
> -        $bazelTarget
> +        ${bazelTarget} \
> +        ${if doCheck then lib.strings.concatStringsSep " " bazelTestTargets else ""}

```suggestion
        ${lib.optionalString doCheck (lib.strings.concatStringsSep " " bazelTestTargets)}
```
