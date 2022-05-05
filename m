From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Thu, 05 May 2022 08:20:34 +0000
Message-ID: <169296.rc865661033@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc865347570@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc865347570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865661033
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

But we have no intention to support multiple versions of qt6 as previously discussed, and have a bunch of duplicated files in nixpkgs is not the best thing I could imagine.
