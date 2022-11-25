From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtwebengine: build using python3
Date: Fri, 25 Nov 2022 08:57:19 +0000
Message-ID: <202632.rc1032140116@nixpkgs.nixlore.dev>
In-Reply-To: <202632.rc1031363019@nixpkgs.nixlore.dev>
References: <202632@nixpkgs.nixlore.dev> <202632.rc1031363019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202632#discussion_r1032140116
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -56,6 +57,9 @@ qtModule {
>        # TODO: be more precise
>        patchShebangs .
>      )
> +  '' + lib.optionalString (!isNull catapult) ''

I still think we should just rip off the band-aid now and mark it broken on pre-5.15. https://github.com/NixOS/nixpkgs/issues/201765 is basically halfway done, let's not introduce extra complexity to accomodate something that will be gone in a week anyway.
