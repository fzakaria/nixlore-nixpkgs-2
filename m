From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: build with QT 6
Date: Sat, 06 May 2023 12:48:34 +0000
Message-ID: <230307.rc1186692988@nixpkgs.nixlore.dev>
In-Reply-To: <230307.rc1186692525@nixpkgs.nixlore.dev>
References: <230307@nixpkgs.nixlore.dev> <230307.rc1186692525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230307#discussion_r1186692988
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -108,11 +109,11 @@ stdenv.mkDerivation {
> [...]
> -  ] ++ lib.optionals withQt (with qt5; [ qtbase qtmultimedia qtsvg qttools ])
> -  ++ lib.optionals (withQt && stdenv.isLinux) [ qt5.qtwayland ]
> +  ] ++ lib.optionals withQt (with qt6; [ qtbase qtmultimedia qtsvg qttools qt5compat ])
> +  ++ lib.optionals (withQt && stdenv.isLinux) [ qt6.qtwayland ]
>    ++ lib.optionals stdenv.isLinux [ libcap libnl sbc ]
>    ++ lib.optionals stdenv.isDarwin [ SystemConfiguration ApplicationServices gmp ]
> -  ++ lib.optionals (withQt && stdenv.isDarwin) (with qt5; [ qtmacextras ]);
> +  ++ lib.optionals (withQt && stdenv.isDarwin) (with qt6; [ qtmacextras ]);

> Looks like `qtmacextras` does not exist as a module in Qt6. Does this break WireShark on macOS using Qt6 or is this no longer required with the new version?

Qtmacextras [no longer exists](https://www.qt.io/blog/qt-extras-modules-in-qt-6) in qt6, this line should be deleted.
