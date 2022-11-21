From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 21 Nov 2022 13:52:45 +0000
Message-ID: <202015.rc1028066497@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1027830038@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1027830038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1028066497
X-GitHub-Login: wegank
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

Now using `install_name_tool` in `postInstall`.
