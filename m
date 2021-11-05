From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 05 Nov 2021 18:43:18 +0000
Message-ID: <141883.rc743900923@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc743717458@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc743717458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r743900923
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
> @@ -0,0 +1,73 @@
> [...]
> +    buildInputs = [ perl ];
> +  };
> +  usingAnnulenWebkitFork = lib.versionAtLeast qtbase.version "5.11.0";
> +in
> +qtModule {
> +  pname = "qtwebkit";
> +  qtInputs = [ qtbase qtdeclarative qtlocation qtsensors ]
> +    ++ lib.optional (stdenv.isDarwin && lib.versionAtLeast qtbase.version "5.9.0") qtmultimedia

qt6.qtwebkit does not-yet exist, sorry for the confusion ... should we keep the file anyway?
maybe rename to `qtwebkit.todo.nix`?
