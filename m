From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Thu, 06 Oct 2022 07:43:14 +0000
Message-ID: <192639.rc988659986@nixpkgs.nixlore.dev>
In-Reply-To: <192639.rc986327258@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.rc986327258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r988659986
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
> @@ -31,11 +31,15 @@ buildBazelPackage rec {
>      ./remove-unused-deps.patch
>    ];
>  
> -  bazelFlags = [ "--//bazel:use_local_flex_bison" ];
> +  bazelFlags = [
> +    "--//bazel:use_local_flex_bison"
> +    "--javabase=@bazel_tools//tools/jdk:remote_jdk11"

Is now always needed because of the test-runner @ylecornec?
