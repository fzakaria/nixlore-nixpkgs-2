From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.libusermetrics: init at 1.3.0
Date: Wed, 05 Jul 2023 12:34:35 +0000
Message-ID: <241335.rc1253042642@nixpkgs.nixlore.dev>
In-Reply-To: <241335.rc1253034464@nixpkgs.nixlore.dev>
References: <241335@nixpkgs.nixlore.dev> <241335.rc1253034464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241335#discussion_r1253042642
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/libusermetrics/default.nix b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +    doxygen
> +    intltool
> +    pkg-config
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    cmake-extras

Same as https://github.com/NixOS/nixpkgs/pull/241265#discussion_r1253035383. `strictDeps` makes CMake not see its modules. It's not something that's being executed on the host, and it's pretty much like something in `buildInputs` offering a CMake module, so `buildInputs` seems like the correct place to me.
