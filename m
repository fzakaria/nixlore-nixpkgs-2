From: "ylecornec" <ylecornec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Mon, 03 Oct 2022 12:19:39 +0000
Message-ID: <192639.rc985717564@nixpkgs.nixlore.dev>
In-Reply-To: <192639.rc979056753@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.rc979056753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r985717564
X-GitHub-Login: ylecornec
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

It looks like there is the option to use pname+version as well (see [here](https://github.com/NixOS/nixpkgs/blob/6b1a33bede0e96f19b73e64de6dc4b5cbf400771/pkgs/build-support/build-bazel-package/default.nix#L12)).
