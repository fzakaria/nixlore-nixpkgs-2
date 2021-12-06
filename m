From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Mon, 06 Dec 2021 16:38:24 +0000
Message-ID: <141883.rc763177047@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r763177047
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +        };
> +      } ../hooks/qmake-hook.sh;
> +
> +      qmake2cmake = callPackage ../qmake2cmake.nix { inherit srcs; };
> +
> +      wrapQtAppsHook = makeSetupHook {
> +        deps = [ self.qtbase.dev makeWrapper ]
> +          ++ lib.optional stdenv.isLinux self.qtwayland.dev;

this adds a `qtwayland` dependency to all `wrapQtAppsHook` apps ... lets call it a feature
