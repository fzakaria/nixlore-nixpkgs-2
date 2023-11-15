From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Wed, 15 Nov 2023 11:49:47 +0000
Message-ID: <260580.rc1394094976@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1391334539@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1391334539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1394094976
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,28 @@
> [...]
> -    substituteInPlace $out/share/applications/viber.desktop \
> -      --replace /opt/viber/Viber $out/opt/viber/Viber \
> -      --replace /usr/share/ $out/share/
> +{ callPackage, buildFHSEnv }:
> +let
> +  unwrapped = callPackage ./unwrapped.nix { };
> +in
> +buildFHSEnv

The application /seems/ to fall victim of [QTBUG-117899](https://bugreports.qt.io/browse/QTBUG-117899).
I also reported an ABI break which affects the application, see the [relevant codereview.](https://codereview.qt-project.org/c/qt/qtdeclarative/+/468501/11/src/qml/qml/qqmlprivate.h#706)

I think it may be worth waiting for Viber to release an update with a matching Qt version before removing the bundled dependencies.
