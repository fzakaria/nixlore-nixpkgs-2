From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: init at 0.6.38
Date: Sat, 31 Dec 2022 16:14:54 +0000
Message-ID: <208393.rc1059660182@nixpkgs.nixlore.dev>
In-Reply-To: <208393.patch.2e59fd5ffc1a@nixpkgs.nixlore.dev>
References: <208393@nixpkgs.nixlore.dev> <208393.patch.2e59fd5ffc1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208393#discussion_r1059660182
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      libXcursor
> +      libXi
> +      libXrandr
> +      libGL
> +    ] ++
> +    lib.optionals stdenv.isDarwin [
> +      libobjc
> +    ];

```suggestion
  buildInputs = [
    openssl
    fontconfig
    nasm
  ] ++ lib.optionals stdenv.isLinux [
    libX11
    libXcursor
    libXi
    libXrandr
    libGL
  ] ++ lib.optionals stdenv.isDarwin [
    libobjc
  ];
```
