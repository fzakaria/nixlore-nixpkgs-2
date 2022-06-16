From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 16 Jun 2022 14:00:19 +0000
Message-ID: <177538.rc899116650@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.20642e2ab0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r899116650
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -50,11 +56,8 @@ stdenv.mkDerivation rec {
> [...]
>      docbook-xsl-nons
>      docbook_xml_dtd_45
> -    python3 # for data-generators
> -    systemd # used for checks to install systemd user service
> -    dbus # used for checks and pkg-config to install dbus service/s
> -  ] ++ checkInputs; # gi is in the main meson.build and checked regardless of
> -                    # whether tests are enabled
> +    (buildPackages.python3.withPackages (p: [ p.pygobject3 ]))

can be switched to use pythonForBuild once https://github.com/NixOS/nixpkgs/pull/177888 is merged
