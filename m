From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: build with QT 6
Date: Sat, 06 May 2023 13:33:17 +0000
Message-ID: <230307.rc1186698487@nixpkgs.nixlore.dev>
In-Reply-To: <230307.rc1186692525@nixpkgs.nixlore.dev>
References: <230307@nixpkgs.nixlore.dev> <230307.rc1186692525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230307#discussion_r1186698487
X-GitHub-Login: lorenz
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

Removed that line. Sadly I have no macOS to test the Darwin build on.
