From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoll-shim: init at unstable-2023-02-05
Date: Tue, 21 Mar 2023 22:20:21 +0000
Message-ID: <222380.rc1144046209@nixpkgs.nixlore.dev>
In-Reply-To: <222380.rc1143718446@nixpkgs.nixlore.dev>
References: <222380@nixpkgs.nixlore.dev> <222380.rc1143718446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222380#discussion_r1144046209
X-GitHub-Login: alyssais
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

> I've got `ALLOWS_ONESHOT_TIMERS_WITH_TIMEOUT_ZERO` evaluated to true on my builds, but they are clearly not cross compiled, so I can't say much.

That's what I was looking for! When natively compiling, it can run a test program, but when cross compiling, it can't do that, so we have to check in advance what value it produces for native compilation on each platform.
