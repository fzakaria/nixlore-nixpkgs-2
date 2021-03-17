From: "jackgerrits" <jackgerrits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vowpal-wabbit: init at 8.9.2
Date: Wed, 17 Mar 2021 21:20:49 +0000
Message-ID: <116645.rc596391127@nixpkgs.nixlore.dev>
In-Reply-To: <116645.rc596390257@nixpkgs.nixlore.dev>
References: <116645@nixpkgs.nixlore.dev> <116645.rc596390257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116645#discussion_r596391127
X-GitHub-Login: jackgerrits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rapidjson
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DVW_INSTALL=ON"
> +    "-DBUILD_TESTS=OFF"

The default cmake parameters also turn off tests `-DBUILD_TESTING=OFF`. But I turned them off as they add to build time and aren't run in this build
