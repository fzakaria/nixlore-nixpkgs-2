From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: build on macOS
Date: Tue, 17 Jan 2023 21:15:57 +0000
Message-ID: <208826.rc1072829355@nixpkgs.nixlore.dev>
In-Reply-To: <208826.rc1072263469@nixpkgs.nixlore.dev>
References: <208826@nixpkgs.nixlore.dev> <208826.rc1072263469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208826#discussion_r1072829355
X-GitHub-Login: SuperSandro2000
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

for cross you would need to use buildPackages.icoutils but generally building nativeBuildInputs is preferred
