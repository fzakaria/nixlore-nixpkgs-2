From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxnet: 1.8.0 -> 1.9.1
Date: Sat, 24 Sep 2022 23:59:48 +0000
Message-ID: <192512.rc979332566@nixpkgs.nixlore.dev>
In-Reply-To: <192512.patch.5ac4f45f728f@nixpkgs.nixlore.dev>
References: <192512@nixpkgs.nixlore.dev> <192512.patch.5ac4f45f728f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192512#discussion_r979332566
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -13,25 +13,26 @@ assert cudnnSupport -> cudaSupport;
> [...]
> -    # Fix build error https://github.com/apache/incubator-mxnet/issues/19405
> +    # Remove the following two patches when updating mxnet to 2.0.
>      (fetchpatch {
> -      name = "mxnet-fix-gcc-linker-error-1.patch";
> -      url = "https://github.com/apache/incubator-mxnet/commit/78e31d66d19e385ca4ef73245ce79a47e375d8d1.diff";
> -      sha256 = "sha256-UfmGhh4RbvrEOXe6IJxHm1Aqpy1gS6gHxrX5KQBXjv4=";
> +      name = "1-auto-disable-sse-for-non-x86.patch";
> +      url = "https://github.com/apache/incubator-mxnet/commit/55e69871d4cadec51a8bbb6700131065388cb0b9.patch";

Does this commit have a variant that exists on an upstream branch? If not does it belong to an unmerged PR you could link to?
