From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtwebengine: build using python3
Date: Thu, 24 Nov 2022 23:57:41 +0000
Message-ID: <202632.rc1031916150@nixpkgs.nixlore.dev>
In-Reply-To: <202632.rc1031363019@nixpkgs.nixlore.dev>
References: <202632@nixpkgs.nixlore.dev> <202632.rc1031363019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202632#discussion_r1031916150
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -56,6 +57,9 @@ qtModule {
>        # TODO: be more precise
>        patchShebangs .
>      )
> +  '' + lib.optionalString (!isNull catapult) ''

Right, forgot about this, coupled with the way we have nested set this is a problem.

Maybe somehow signal the intent in the name of the parameter? In what situations is this being set to null? I don't see that being docuemnted.

If this is for "bootstrapping" the build, a parameter for `buildWithCatapult ? true` with `false` being set when bootstrapping would explain why. Otherwise some name explaining the use-case.

If this is a python2/python3 difference, could this be handled by looking at the python interpreter to discern the reason? (And with a comment explaining why.)
