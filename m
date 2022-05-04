From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 04 May 2022 20:55:48 +0000
Message-ID: <169296.rc865378692@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865378692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,264 @@
> [...]
> +    python3
> +    at-spi2-core
> +  ]
> +  ++ lib.optionals (!stdenv.isDarwin) ([ libinput ] ++ lib.optional withGtk3 gtk3)
> +  ++ lib.optional developerBuild gdb
> +  ++ lib.optional (cups != null) cups
> +  ++ lib.optional (libmysqlclient != null) libmysqlclient
> +  ++ lib.optional (postgresql != null) postgresql;

That is not supported by the inputs and I don't think we should support more overwrites to null. We should add boolean flags probably.
