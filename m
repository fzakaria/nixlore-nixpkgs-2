From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracy: init at 0.6.3
Date: Wed, 03 Jun 2020 08:10:22 +0000
Message-ID: <89292.rc434386157@nixpkgs.nixlore.dev>
In-Reply-To: <89292.patch.59eaa4a590e7@nixpkgs.nixlore.dev>
References: <89292@nixpkgs.nixlore.dev> <89292.patch.59eaa4a590e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89292#discussion_r434386157
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    [glfw]
> +    ++ lib.optionals stdenv.isDarwin [darwin.apple_sdk.frameworks.Carbon
> +                                      darwin.apple_sdk.frameworks.AppKit
> +                                      freetype ]
> +    ++ lib.optionals stdenv.isLinux [gtk2 tbb];
> +
> +  CFLAGS = lib.optionalString stdenv.isLinux "-ltbb"
> +             + lib.optionalString stdenv.cc.isClang "-faligned-allocation";

This will be invalid if both isLinux and isClang is true because of a missing space.
