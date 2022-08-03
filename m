From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wasmedge: init at 0.10.1
Date: Wed, 03 Aug 2022 06:18:29 +0000
Message-ID: <184801.rc936275700@nixpkgs.nixlore.dev>
In-Reply-To: <184801.rc935581005@nixpkgs.nixlore.dev>
References: <184801@nixpkgs.nixlore.dev> <184801.rc935581005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184801#discussion_r936275700
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [cmake lld boost gtest spdlog];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DWASMEDGE_BUILD_TESTS=OFF" # Tests are downloaded using git
> +    "-DWASMEDGE_BUILD_AOT_RUNTIME=OFF" # Fails otherwise

As I said, I tried it already but fails with the same error. Not sure if it is relevant, but the AUR PKGBUILD also keeps that flag turned off.
