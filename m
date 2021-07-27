From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Tue, 27 Jul 2021 23:33:45 +0000
Message-ID: <131674.rc677869537@nixpkgs.nixlore.dev>
In-Reply-To: <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev> <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#discussion_r677869537
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/qtscrcpy/default.nix b/pkgs/misc/qtscrcpy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    sha256 = "sha256-2d7AIUra7Uc/N0Ako8JYo07GUTPNgorxl2hmeDJOGPU=";
> +  };
> +
> +  nativeBuildInputs = [ cmake libsForQt5.wrapQtAppsHook copyDesktopItems ];
> +  buildInputs = with libsForQt5.qt5 ;[ qttools.dev qtx11extras.dev ];
> +
> +  patchPhase = ''
> +    sed -i 's@"../../../third_party/adb/linux/adb"@"${android-tools.out}/bin/adb"@g' ./QtScrcpy/main.cpp

substituteInPlace ./QtScrcpy/main.cpp --replace "orig" "repl"
