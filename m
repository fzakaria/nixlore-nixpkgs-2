From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Tue, 04 Oct 2022 00:01:46 +0000
Message-ID: <192639.rc986327258@nixpkgs.nixlore.dev>
In-Reply-To: <192639.patch.6b1a33bede0e@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.patch.6b1a33bede0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r986327258
X-GitHub-Login: hzeller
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

What are the javabase flags needed for ? This looks like flags that should be in the `build-bazel-package` itself.

I can understand that this might be moved there later in a separate pull request to not affect all bazel projects at once.

But in any case, it might be useful adding a comment describing why this is needed.
