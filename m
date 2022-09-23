From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Fri, 23 Sep 2022 20:52:48 +0000
Message-ID: <192639.rc979056753@nixpkgs.nixlore.dev>
In-Reply-To: <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.patch.b739da06931e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r979056753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -50,13 +53,59 @@ let
> [...]
> +            ${lib.strings.concatStringsSep " " targets}
> +        '';
>  
> -in stdenv.mkDerivation (fBuildAttrs // {
> -  inherit name bazelFlags bazelBuildFlags bazelFetchFlags bazelTarget;
> +in
> +stdenv.mkDerivation (fBuildAttrs // {
> +  inherit doCheck name bazelFlags bazelBuildFlags bazelTestFlags bazelFetchFlags bazelTarget bazelTestTargets;

This should be switch to pname+version at some point.
