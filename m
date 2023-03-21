From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoll-shim: init at unstable-2023-02-05
Date: Tue, 21 Mar 2023 16:33:37 +0000
Message-ID: <222380.rc1143687904@nixpkgs.nixlore.dev>
In-Reply-To: <222380.patch.5a0236306ab0@nixpkgs.nixlore.dev>
References: <222380@nixpkgs.nixlore.dev> <222380.patch.5a0236306ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222380#discussion_r1143687904
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/epoll-shim/default.nix b/pkgs/development/libraries/epoll-shim/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PKGCONFIGDIR=${placeholder "out"}/lib/pkgconfig"
> +    "-DBUILD_TESTING=${lib.boolToString doCheck}"
> +  ];
> +
> +  # https://github.com/jiixyj/epoll-shim/issues/41
> +  # https://github.com/jiixyj/epoll-shim/pull/34
> +  doCheck = false;

If the tests are only flaky on Darwin, let's only disable the tests on Darwin.
