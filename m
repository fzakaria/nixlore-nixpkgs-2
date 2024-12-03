From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtspell: init at 1.0.1
Date: Tue, 03 Dec 2024 12:47:53 +0000
Message-ID: <258143.rc1867666588@nixpkgs.nixlore.dev>
In-Reply-To: <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
References: <258143@nixpkgs.nixlore.dev> <258143.patch.142346385c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258143#discussion_r1867666588
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtspell/default.nix b/pkgs/development/libraries/qtspell/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cmake
> +    doxygen
> +    pkg-config
> +    kdePackages.qttools
> +  ];
> +
> +  buildInputs =
> +    [ enchant ]

qtbase is not missing now, it may  be propagated by qttools as a dependency. We should not rely on this behavior, qttool is nativeBuildInputs, and may not find qtbase when cross-compiling

Should add 'qtbase' here
