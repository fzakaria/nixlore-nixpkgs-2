From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evolution-data-server: add darwin support
Date: Tue, 18 Oct 2022 18:10:41 +0000
Message-ID: <196577.rc998562892@nixpkgs.nixlore.dev>
In-Reply-To: <196577.patch.b082de986e23@nixpkgs.nixlore.dev>
References: <196577@nixpkgs.nixlore.dev> <196577.patch.b082de986e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196577#discussion_r998562892
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
> @@ -101,13 +109,15 @@ stdenv.mkDerivation rec {
> [...]
> -    webkitgtk_5_0
> -  ];
> +  ] ++ lib.optionals stdenv.isLinux [
> +    libaccounts-glib
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    libiconv
> +  ]
> +  ++ lib.optional withGtk3 gtk3

Could you keep the `lib.optionals` so that the style is consistent?
