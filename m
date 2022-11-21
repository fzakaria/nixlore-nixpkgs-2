From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 21 Nov 2022 10:24:18 +0000
Message-ID: <202015.rc1027830038@nixpkgs.nixlore.dev>
In-Reply-To: <202015@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1027830038
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -30,6 +31,18 @@ in gcc11Stdenv.mkDerivation {
> [...]
> +    chmod -R +w serenity
> +  ''
> +  # https://github.com/SerenityOS/serenity/issues/10055
> +  + lib.optionalString stdenv.isDarwin ''
> +    sed -i '/MACOSX_BUNDLE/d' CMakeLists.txt
> +    substituteInPlace serenity/Meta/Lagom/CMakeLists.txt \
> +      --replace "@rpath" "${placeholder "out"}/lib"
> +  '';

Do you know how to fix this upstream? If yes, could you send them a patch?

(linking the upstream issue here to cross-reference: https://github.com/SerenityOS/serenity/issues/10055)
