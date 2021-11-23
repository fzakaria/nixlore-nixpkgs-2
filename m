From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGraalvmNativeImage: init
Date: Tue, 23 Nov 2021 15:50:04 +0000
Message-ID: <147136.rc755265217@nixpkgs.nixlore.dev>
In-Reply-To: <147136.patch.a5c0f59bf732@nixpkgs.nixlore.dev>
References: <147136@nixpkgs.nixlore.dev> <147136.patch.a5c0f59bf732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147136#discussion_r755265217
X-GitHub-Login: leo60228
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

Is there a reason for using GraalVM 11 instead of 17? Both are LTS, I believe.
