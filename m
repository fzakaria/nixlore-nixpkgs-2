From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 18:03:30 +0000
Message-ID: <171959.rc867378590@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867378590
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -228,14 +237,35 @@ stdenv.mkDerivation rec {
> [...]
>          "plasma-client-tests"
> -      ] ++ [ "arrow-gcsfs-test" ];
> +      ] ++ [
> +        "arrow-gcsfs-test"
> +      ] ++ lib.optionals enableCuda [
> +        # we can run this but it requires access to /run/opengl-driver and some
> +        # other things under /dev, see https://github.com/NixOS/nix/issues/4489
> +        "arrow-cuda-test"

This is the sort of thing that I had in mind for https://github.com/samuela/cuda-nix-testsuite/, but it's currently beta-status and adding tests to it is entirely optional.
