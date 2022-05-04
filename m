From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 04 May 2022 20:38:35 +0000
Message-ID: <169296.rc865347570@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865347570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +        inherit (darwin.apple_sdk.frameworks) CoreFoundation WebKit;
> +      };
> +
> +      wrapQtAppsHook = makeSetupHook
> +        {
> +          deps = [ self.qtbase.dev makeWrapper ]
> +            ++ lib.optional stdenv.isLinux self.qtwayland.dev;
> +        } ../qt-5/hooks/wrap-qt-apps-hook.sh;

Can we do something easy about the 5 in the path? Maybe create a common qt directory?
