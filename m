From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: Fix build flags
Date: Tue, 14 Jul 2020 21:50:09 +0000
Message-ID: <93128.rc454666258@nixpkgs.nixlore.dev>
In-Reply-To: <93128.patch.d2694d936ef8@nixpkgs.nixlore.dev>
References: <93128@nixpkgs.nixlore.dev> <93128.patch.d2694d936ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93128#discussion_r454666258
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -193,13 +194,15 @@ stdenv.mkDerivation (args // {
>      # This needs to be done after postBuild: packages like `cargo` do a pushd/popd in
>      # the pre/postBuild-hooks that need to be taken into account before gathering
>      # all binaries to install.
> -    bins=$(find $releaseDir \
> +    mkdir -p $tmpDir
> +    cp -vr $releaseDir/* $tmpDir/

Before merging, the `-v` should be removed.
