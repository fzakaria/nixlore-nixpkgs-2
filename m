From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlsunset: init at 0.1.0
Date: Wed, 18 Nov 2020 10:30:56 +0000
Message-ID: <103606.rc525978156@nixpkgs.nixlore.dev>
In-Reply-To: <103606.rc525729553@nixpkgs.nixlore.dev>
References: <103606@nixpkgs.nixlore.dev> <103606.rc525729553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103606#discussion_r525978156
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlsunset/default.nix b/pkgs/tools/wayland/wlsunset/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://git.sr.ht/~kennylevinsen/wlsunset/archive/${version}.tar.gz";
> +    sha256 = "0g7mk14hlbwbhq6nqr84452sbgcja3hdxsqf0vws4njhfjgqiv3q";
> +  };
> +
> +  nativeBuildInputs = [ meson pkg-config ninja wayland ];
> +  buildInputs = [ wayland wayland-protocols ];

AFAIK it actually should because `wayland-scanner` is a "build-time" dependency and the `wayland` library is a "run-time" dependency.
