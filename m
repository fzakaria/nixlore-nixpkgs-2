From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 14 May 2023 13:09:43 +0000
Message-ID: <186484.rc1193144754@nixpkgs.nixlore.dev>
In-Reply-To: <186484.r1425547919@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.r1425547919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1193144754
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -224,30 +225,42 @@ in {
> [...]
> +
> +      ]
> +      # Add support for serenity
> +      # https://github.com/SerenityOS/serenity/tree/9ca21ba1d55a5d02c1c92154cd682adc695d2c81/Ports/openssl/patches
> +      ++ lib.optionals stdenv.hostPlatform.isSerenity ([
> +        ./support-serenity.patch
> +        ./3.0/serenity-os-data.patch
> +      ]);

parens here are unnecessary
