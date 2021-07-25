From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Sun, 25 Jul 2021 23:31:20 +0000
Message-ID: <129333.rc676217886@nixpkgs.nixlore.dev>
In-Reply-To: <129333.patch.ce1fba349ac0@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.patch.ce1fba349ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r676217886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui-official/default.nix b/pkgs/applications/networking/protonvpn-gui-official/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    rev = version;
> +    sha256 = "081f7bdbi1j3nkm0kf3flpaj0xvfwgnn0svbqpqgnqc1bjycag5y";
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook gobject-introspection imagemagick ];
> +
> +  buildInputs = [ gtk3 ]
> +    ++ lib.optional withIndicator [ libappindicator-gtk3 ];

```suggestion
    ++ lib.optionals withIndicator [ libappindicator-gtk3 ];
```
