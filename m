From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: init at 0.6.0
Date: Sat, 11 Sep 2021 03:16:14 +0000
Message-ID: <137315.rc706549674@nixpkgs.nixlore.dev>
In-Reply-To: <137315.patch.3935d8a9d249@nixpkgs.nixlore.dev>
References: <137315@nixpkgs.nixlore.dev> <137315.patch.3935d8a9d249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137315#discussion_r706549674
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/airshipper/default.nix b/pkgs/games/airshipper/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +  nativeBuildInputs = [ pkg-config makeWrapper copyDesktopItems ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/airshipper" \
> +      --set LD_LIBRARY_PATH "${lib.makeLibraryPath ([ vulkan-loader wayland wayland-protocols libxkbcommon libX11 libXrandr libXi libXcursor ])}"
> +  '';
> +

```suggestion

```
