From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtwebengine: build using python3
Date: Thu, 24 Nov 2022 23:50:05 +0000
Message-ID: <202632.rc1031914691@nixpkgs.nixlore.dev>
In-Reply-To: <202632.rc1031363019@nixpkgs.nixlore.dev>
References: <202632@nixpkgs.nixlore.dev> <202632.rc1031363019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202632#discussion_r1031914691
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -56,6 +57,9 @@ qtModule {
>        # TODO: be more precise
>        patchShebangs .
>      )
> +  '' + lib.optionalString (!isNull catapult) ''

One problem is that adding a package called catapult to Nixpkgs would break the build of e.g. `libsForQt514.qtwebengine`. Maybe I should explicitly set `catapult = null` there.
