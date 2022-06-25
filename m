From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldtk: init at 1.1.3
Date: Sat, 25 Jun 2022 00:48:41 +0000
Message-ID: <178896.rc906611579@nixpkgs.nixlore.dev>
In-Reply-To: <178896.rc906551850@nixpkgs.nixlore.dev>
References: <178896@nixpkgs.nixlore.dev> <178896.rc906551850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178896#discussion_r906611579
X-GitHub-Login: AndersonTorres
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

There is no a priori prohibition to precompiled packages in NixOS.
Also, it is not always easy to build a package from sources - look at the guy trying to compile KoReader:

https://github.com/NixOS/nixpkgs/pull/178557

I would only suggest to rename it to `ldtk-appimage` in order to differentiate future source-based build expressions.
