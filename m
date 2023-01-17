From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: build on macOS
Date: Tue, 17 Jan 2023 14:18:31 +0000
Message-ID: <208826.rc1072266799@nixpkgs.nixlore.dev>
In-Reply-To: <208826.rc1072263469@nixpkgs.nixlore.dev>
References: <208826@nixpkgs.nixlore.dev> <208826.rc1072263469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208826#discussion_r1072266799
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -15,26 +17,52 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString stdenv.isLinux ''
>      # Convert and install desktop icon
>      mkdir -p $out/share/pixmaps
> -    icotool --extract --index 1 --output $out/share/pixmaps/teeworlds.png $src/other/icons/teeworlds.ico
> +    ${icoutils}/bin/icotool --extract --index 1 --output $out/share/pixmaps/teeworlds.png $src/other/icons/teeworlds.ico

This tool is not used on macOS. Doing it this way instead of conditionally adding it to `nativeBuildInputs` is simpler.
