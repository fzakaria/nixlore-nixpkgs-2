From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 28 Nov 2022 22:38:30 +0000
Message-ID: <202015.rc1034121793@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.1b23119f2186@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.1b23119f2186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034121793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix b/pkgs/development/libraries/qt-6/modules/qtconnectivity.nix
> @@ -5,11 +5,13 @@
> [...]
>  
>  qtModule {
>    pname = "qtconnectivity";
>    qtInputs = [ qtbase qtdeclarative ];
> -  buildInputs = [ bluez ];
> +  buildInputs = lib.optionals stdenv.isLinux [ bluez ];
>    nativeBuildInputs = [ pkg-config ];
> +  propagatedBuildInputs = lib.optionals stdenv.isDarwin [ PCSC ];

We should try to keep nativeBuild-, build- and then propagatedBuildInputs.
