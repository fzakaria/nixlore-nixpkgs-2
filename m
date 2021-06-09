From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligjpeg-turbo: v7 and 8 abi compatibility
Date: Wed, 09 Jun 2021 17:09:47 +0000
Message-ID: <126383.rc648509373@nixpkgs.nixlore.dev>
In-Reply-To: <126383.patch.37da9fdd2241@nixpkgs.nixlore.dev>
References: <126383@nixpkgs.nixlore.dev> <126383.patch.37da9fdd2241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126383#discussion_r648509373
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
> @@ -1,6 +1,12 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, nasm
>  , openjdk
>  , enableJava ? false # whether to build the java wrapper
> +, enableJpeg7 ? false # whether to build libjpeg.so.7
> +, enableJpeg8 ? false # whether to build libjpeg.so.8

Is it allowed to set both of these to `true`? What happens in that case?

If it's not allowed, it would make sense to add an evaluation-time assertion that ensures that only one of them is true.

Also, does `whether to build libjpeg.so.7` mean it just creates the additional file, or is the unversioned `libturbojpeg.so` file then linked to thiis version?
