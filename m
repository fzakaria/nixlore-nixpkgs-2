From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redis-desktop-manager: Fix 'missing plugin "xcb"'
Date: Wed, 17 Feb 2021 09:58:31 +0000
Message-ID: <113293.rc577475271@nixpkgs.nixlore.dev>
In-Reply-To: <113293.rc577217649@nixpkgs.nixlore.dev>
References: <113293@nixpkgs.nixlore.dev> <113293.rc577217649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113293#discussion_r577475271
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redis-desktop-manager/default.nix b/pkgs/applications/misc/redis-desktop-manager/default.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config qmake ];
>    buildInputs = [
>      libssh2 qtbase qtdeclarative qtgraphicaleffects qtimageformats
> -    qtquick1 qtquickcontrols qtsvg qttools qtcharts
> +    qtquick1 qtquickcontrols qtquickcontrols2 qtsvg qttools qtcharts

I'm pretty sure it does. it uses controls from both versions ([ImageButton](https://github.com/uglide/RedisDesktopManager/blob/0.9.1/src/qml/common/ImageButton.qml#L2) uses v2, [most other controls](https://github.com/uglide/RedisDesktopManager/blob/0.9.1/src/qml/common/AddressInput.qml#L3) uses v1). To double check, I'm trying to build without the `qtquickcontrols`, but I expect it to fail to work.
