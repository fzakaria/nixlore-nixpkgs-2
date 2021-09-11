From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: init at 0.6.0
Date: Sat, 11 Sep 2021 17:21:46 +0000
Message-ID: <137315.rc706637990@nixpkgs.nixlore.dev>
In-Reply-To: <137315.rc706636267@nixpkgs.nixlore.dev>
References: <137315@nixpkgs.nixlore.dev> <137315.rc706636267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137315#discussion_r706637990
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/airshipper/default.nix b/pkgs/games/airshipper/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libXi
> +    libXcursor
> +  ];
> +  nativeBuildInputs = [ pkg-config makeWrapper copyDesktopItems ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/airshipper" \
> +      --set LD_LIBRARY_PATH "${lib.makeLibraryPath ([ vulkan-loader wayland wayland-protocols libxkbcommon libX11 libXrandr libXi libXcursor ])}"

Did it in 3935d8a9d2497424d72d4c774c4851d5c5e19fdc
