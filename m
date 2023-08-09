From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: remove overrideScope'
Date: Wed, 09 Aug 2023 10:57:09 +0000
Message-ID: <245905.rc1288309083@nixpkgs.nixlore.dev>
In-Reply-To: <245905.rc1277779060@nixpkgs.nixlore.dev>
References: <245905@nixpkgs.nixlore.dev> <245905.rc1277779060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245905#discussion_r1288309083
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -329,9 +329,8 @@ let
>          propagatedBuildInputs = [ self.qtbase.dev buildPackages.makeBinaryWrapper ]
>            ++ lib.optional stdenv.isLinux self.qtwayland.dev;
>        } ../hooks/wrap-qt-apps-hook.sh;
> -    } // lib.optionalAttrs config.allowAliases {
> -      # remove before 23.11
> -      overrideScope' = lib.warn "qt5 now uses makeScopeWithSplicing which does not have \"overrideScope'\", use \"overrideScope\"." self.overrideScope;
> +
> +      overrideScope' = throw "qt5 now uses makeScopeWithSplicing which does not have \"overrideScope'\", use \"overrideScope\".";

> Considering this is not used in nixpkgs, it's likely not used outside of it too. Makes sense to not pollute code with error messages that will not be seen by anyone.

It's not used in nixpkgs because all the usages were changed when the set was converted to makeScopeWithSplicing. :)
