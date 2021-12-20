From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: 7.3.0 -> 7.4.0
Date: Mon, 20 Dec 2021 09:02:37 +0000
Message-ID: <151388.rc772187120@nixpkgs.nixlore.dev>
In-Reply-To: <151388.patch.10ce0204ac70@nixpkgs.nixlore.dev>
References: <151388@nixpkgs.nixlore.dev> <151388.patch.10ce0204ac70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151388#discussion_r772187120
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
> @@ -55,14 +55,14 @@
> [...]
> -    url = "mirror://kde/stable/${pname}/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-la6pO+HP05u1IzO4Kz5Xv2gIDH0TGddU0WeiD22+RVE=";
> +    url = "mirror://kde/stable/${pname}/${version}/digiKam-${version}.tar.xz";
> +    sha256 = "sha256-0Iq2bacyu0SbwQEG7BHdne+ls1Yt7TdBsEHbuqcVUEo=";
>    };
>  
> -  nativeBuildInputs = [ cmake doxygen extra-cmake-modules kdoctools wrapGAppsHook ];
> +  nativeBuildInputs = [ cmake doxygen extra-cmake-modules kdoctools wrapGAppsHook wrapQtAppsHook ];

The [manual states](https://nixos.org/manual/nixpkgs/unstable/#qt-default-nix-co-2): `All Qt packages must include wrapQtAppsHook in nativeBuildInputs, or you must explicitly set dontWrapQtApps`.
