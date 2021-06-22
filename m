From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovide: 0b976c3 -> 4159c47f
Date: Tue, 22 Jun 2021 08:57:45 +0000
Message-ID: <127506.rc656019208@nixpkgs.nixlore.dev>
In-Reply-To: <127506.patch.b726f3ba962a@nixpkgs.nixlore.dev>
References: <127506@nixpkgs.nixlore.dev> <127506.patch.b726f3ba962a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127506#discussion_r656019208
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
> @@ -92,9 +84,9 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    postFixup = ''
> -    wrapProgram $out/bin/neovide \
> -      --prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib
> -  '';
> +      wrapProgram $out/bin/neovide \
> +        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd xorg.libXcursor xorg.libXext xorg.libXrandr xorg.libXi ]}

I also added `wayland` and `libxkbcommon` to allow Neovide to run without XWayland on Sway.
