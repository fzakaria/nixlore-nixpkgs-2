From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGraalvmNativeImage: init
Date: Tue, 23 Nov 2021 16:29:01 +0000
Message-ID: <147136.rc755308427@nixpkgs.nixlore.dev>
In-Reply-To: <147136.rc755265217@nixpkgs.nixlore.dev>
References: <147136@nixpkgs.nixlore.dev> <147136.rc755265217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147136#discussion_r755308427
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, jar ? args.src
> +, dontUnpack ? (jar == args.src)
> +  # Extra arguments to be passed to the native-image
> +, extraNativeImageBuildArgs ? [ ]
> +  # XMX size of GraalVM during build
> +, graalvmXmx ? "-J-Xmx6g"
> +  # The GraalVM to use
> +, graalvm ? graalvmCEPackages.graalvm11-ce

I could set this to 17, but them I would set need to set GraalVM 11 to all packages.

I don't think I ever saw a package building with GraalVM 17 instead of 11 yet.
