From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 23:32:52 +0000
Message-ID: <215551.rc1103710730@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1103677987@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1103677987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1103710730
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    pkg-config
> +    cmake
> +    openssl
> +    qemu-utils
> +    asciidoc
> +  ] ++ lib.optional (enableLibnbd) libnbd;
> +
> +  mesonFlags = lib.optional (!enableLibnbd) ["-Dnbd=disabled"];

I had some issues when I was trying to build derivation without libnbd. When I was compiling manually it worked correctly, but with nix - it just returns the error. Maybe it's because some default meson flags that nix uses.

**EDIT**: It seems it is because of -Dauto_features=enabled which is set by default, changed it to auto.
