From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Thu, 18 Mar 2021 13:06:30 +0000
Message-ID: <116724.rc596849447@nixpkgs.nixlore.dev>
In-Reply-To: <116724.rc596836819@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev> <116724.rc596836819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#discussion_r596849447
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -40,9 +49,17 @@ qtModule {
> [...]
> -      ( cd src/3rdparty/chromium; patchShebangs . )
> +      # Patch Chromium build tools
> +      (
> +        cd src/3rdparty/chromium;
> +
> +        # Manually fix unsupported shebangs
> +        substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
> +          --replace "/usr/bin/env -S make -f" "/usr/bin/make -f" || true

It's just so `patchShebangs` will fix it later.
