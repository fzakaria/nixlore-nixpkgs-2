From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoll-shim: init at unstable-2023-02-05
Date: Tue, 21 Mar 2023 17:08:36 +0000
Message-ID: <222380.rc1143742318@nixpkgs.nixlore.dev>
In-Reply-To: <222380.rc1143718446@nixpkgs.nixlore.dev>
References: <222380@nixpkgs.nixlore.dev> <222380.rc1143718446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222380#discussion_r1143742318
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/epoll-shim/default.nix b/pkgs/development/libraries/epoll-shim/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PKGCONFIGDIR=${placeholder "out"}/lib/pkgconfig"
> +    "-DBUILD_TESTING=${lib.boolToString finalAttrs.doCheck}"
> +  ];

I've got `ALLOWS_ONESHOT_TIMERS_WITH_TIMEOUT_ZERO` evaluated to true on my builds, but they are clearly not cross compiled, so I can't say much.

Feel free to update my PR or create a new one (and add yourself as a maintainer).
