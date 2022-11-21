From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 21 Nov 2022 09:56:47 +0000
Message-ID: <202015.rc1027798050@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1027743948@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1027743948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1027798050
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -197,14 +216,22 @@ stdenv.mkDerivation rec {
> [...]
> -    "-DQT_FEATURE_vulkan=ON"
>      "-DQT_FEATURE_openssl_linked=ON"
> +  ] ++ lib.optionals (!stdenv.isDarwin) [
> +    "-DQT_FEATURE_sctp=ON"
> +    "-DQT_FEATURE_journald=ON"
> +    "-DQT_FEATURE_vulkan=ON"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "-DFEATURE_framework=OFF"

We would definitely prefer Qt to be built [as a set of dylibs](https://doc.qt.io/qt-6/macos-building.html) to fit into nixpkgs.
