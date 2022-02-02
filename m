From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 02 Feb 2022 13:41:46 +0000
Message-ID: <141883.rc797617592@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r797617592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,555 @@
> [...]
> +    (
> +      [ libinput ]
> +        ++ lib.optional withGtk3 gtk3
> +    )
> +    ++ lib.optional developerBuild gdb
> +    ++ lib.optional (cups != null) cups
> +    ++ lib.optional (libmysqlclient != null) libmysqlclient
> +    ++ lib.optional (postgresql != null) postgresql

Overwriting things with null in inputs is a relict from before callPackage. Can we please use options for such things?
