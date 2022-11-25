From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 11:21:17 +0000
Message-ID: <202015.rc1032356699@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1027743948@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1027743948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032356699
X-GitHub-Login: Atemu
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

Could you add that as a comment?
