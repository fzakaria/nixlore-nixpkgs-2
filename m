From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Thu, 05 May 2022 08:40:48 +0000
Message-ID: <169296.rc865679084@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc865347570@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc865347570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865679084
X-GitHub-Login: milahu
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

> we have no intention to support multiple versions of qt6

multiple \*minor\* versions

> have a bunch of duplicated files in nixpkgs

this is one file with 2612 bytes. nixpkgs has 260 MB, so that's 0.001 %
also, if it's exactly the same file, it's deduped by git
