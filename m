From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: add aarch64-darwin support
Date: Fri, 14 Apr 2023 11:38:44 +0000
Message-ID: <203310.rc1166727171@nixpkgs.nixlore.dev>
In-Reply-To: <203310.patch.8c1e81959914@nixpkgs.nixlore.dev>
References: <203310@nixpkgs.nixlore.dev> <203310.patch.8c1e81959914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203310#discussion_r1166727171
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -118,12 +157,25 @@ qtModule {
> [...]
> +  ''
> +  + lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace configure.cmake \
> +      --replace "AppleClang" "Clang"
> +    substituteInPlace cmake/Functions.cmake \
> +      --replace "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
> +    substituteInPlace src/3rdparty/chromium/build/config/mac/BUILD.gn \
> +      --replace "\$mac_deployment_target" "${stdenv.targetPlatform.darwinSdkVersion}"

This should be replaced by `"-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.targetPlatform.darwinSdkVersion}"` in `cmakeFlags`.
