From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Mon, 06 Jun 2022 02:00:14 +0000
Message-ID: <176464.rc889775448@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.944781be23e8@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.944781be23e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r889775448
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -119,6 +134,32 @@ stdenv.mkDerivation rec {
> [...]
> +      depsBuildBuild = [ pkgsBuildBuild.makeBinaryWrapper ];
> +    } ''
> +      makeWrapper ${buildPackages.gobject-introspection.dev}/bin/g-ir-scanner \
> +        $out/bin/g-ir-scanner \
> +        --inherit-argv0 \
> +        --add-flags '--use-binary-wrapper=${stdenv.hostPlatform.emulator buildPackages}' \
> +        --add-flags '--use-ldd-wrapper=${buildPackages.prelink}/bin/prelink-rtld' \
> +        --add-flags '--add-include-path=${buildPackages.gobject-introspection.dev}/share/gir-1.0'

this may not be necessary for us
