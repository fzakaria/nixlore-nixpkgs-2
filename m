From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 20:59:03 +0000
Message-ID: <107348.rc547504865@nixpkgs.nixlore.dev>
In-Reply-To: <107348.rc547493506@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.rc547493506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547504865
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/microdnf/default.nix b/pkgs/tools/package-management/microdnf/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig pcre glib libpeas cmake gettext libsmartcols help2man libdnf ];
> +  buildInputs = [ meson ];
> +
> +  # Remove manpage generation which dies because of meson issues addressed in postInstall.
> +  patches = stdenv.lib.optionals stdenv.isDarwin [ ./disable_manpage_generation.patch ];
> +
> +  # install_name_tool to fix a meson issue https://github.com/NixOS/nixpkgs/issues/34545

The setup hooks of both `meson` and `cmake` override `configurePhase` if it has not been overridden before. Obviously this is mutually exclusive. But you can force one or the other using `dontUseMesonConfigure = true;` or `dontUseCmakeConfigure = true;`.

I prefer Meson for packages since it is much harder to mess up the build scripts so the project is usually a better quality.
