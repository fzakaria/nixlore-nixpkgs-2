From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Mon, 18 Sep 2023 18:27:38 +0000
Message-ID: <235226.rc1329126600@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1326335453@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1326335453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1329126600
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +    zlib
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    libiconv
> +  ] ++ lib.optionals cudaSupport [
> +    cuda-redist

> I found this approach in other packages, so I just followed the pattern.

The `symlinkJoin` trick is still necessary for packages that use `FindCUDA.cmake`, but the preferred way is to use `FindCUDAToolkit.cmake` and avoid `symlinkJoin`. One of the costs of `symlinkJoin` is increased runtime closure size
