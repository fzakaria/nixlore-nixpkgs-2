From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Thu, 05 May 2022 07:16:03 +0000
Message-ID: <169296.rc865613996@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc865347570@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc865347570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865613996
X-GitHub-Login: NickCao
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

Does a single setup hook worth it's own directory? There's not much code to share between qt 5 and 6 beyond that.
