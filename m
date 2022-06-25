From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldtk: init at 1.1.3
Date: Sat, 25 Jun 2022 18:02:08 +0000
Message-ID: <178896.rc906709200@nixpkgs.nixlore.dev>
In-Reply-To: <178896.rc906551850@nixpkgs.nixlore.dev>
References: <178896@nixpkgs.nixlore.dev> <178896.rc906551850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178896#discussion_r906709200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ldtk/default.nix b/pkgs/applications/editors/ldtk/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/deepnight/ldtk/releases/download/v${version}/ubuntu-distribution.zip";
> +    sha256 = "sha256-qw7+4k4IH2+9DX4ny8EBbSlyXBrk/y91W04+zWPGupk=";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  buildInputs = [ appimage-run ];

> There is no a priori prohibition to precompiled packages in NixOS.

We always prefer building from source if it is easily possible.

> I would only suggest to rename it to `ldtk-appimage` in order to differentiate future source-based build expressions.

No, we should set meta data to reflect that it isn't build from source.
