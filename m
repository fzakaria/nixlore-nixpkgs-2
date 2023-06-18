From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] natural-pong: init at 0.1.0
Date: Sun, 18 Jun 2023 14:22:21 +0000
Message-ID: <234019.rc1233314842@nixpkgs.nixlore.dev>
In-Reply-To: <234019.patch.3cd00618e6bb@nixpkgs.nixlore.dev>
References: <234019@nixpkgs.nixlore.dev> <234019.patch.3cd00618e6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234019#discussion_r1233314842
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/natural-pong/default.nix b/pkgs/games/natural-pong/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +in rustPlatform.buildRustPackage {
> +  pname = "natural-pong";
> +  version = "0.1.0";
> +  cargoHash = "sha256-jfeQjZrGyGXQ298naakiDpSlbl116ZKyi0RBkLnlwsA=";
> +
> +  buildInputs = buildInputs;
> +  nativeBuildInputs = nativeBuildInputs;

instead of using the let binding you should just do:
```suggestion
  buildInputs = [
    udev 
    alsa-lib 
    vulkan-loader
    xorg.libX11 
    xorg.libXcursor 
    xorg.libXrandr
    xorg.libXi
    libxkbcommon
    wayland
  ];
  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];
```
