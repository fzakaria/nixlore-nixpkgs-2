From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoll-shim: init at unstable-2023-02-05
Date: Tue, 21 Mar 2023 16:54:57 +0000
Message-ID: <222380.rc1143718446@nixpkgs.nixlore.dev>
In-Reply-To: <222380.patch.5a0236306ab0@nixpkgs.nixlore.dev>
References: <222380@nixpkgs.nixlore.dev> <222380.patch.5a0236306ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222380#discussion_r1143718446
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

Ah right I remember, to cross compile it needs:

```suggestion
  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
    "-DALLOWS_ONESHOT_TIMERS_WITH_TIMEOUT_ZERO=${lib.boolToString {
      dragonfly = true;
      freebsd = true;
      netbsd = false;
      openbsd = true;
    }.${stdenv.hostPlatform.parsed.kernel.name}}";
```

I don't know what the right value for Darwin is though — you'd have to check in the CMake cache.

(And if you'd rather skip this and let me fix it in a follow up PR, that's fine.)
