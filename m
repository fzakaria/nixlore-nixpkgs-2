From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Wed, 30 Aug 2023 10:02:39 +0000
Message-ID: <252283.rc1310022657@nixpkgs.nixlore.dev>
In-Reply-To: <252283.patch.5d3ca06db30c@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev> <252283.patch.5d3ca06db30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283#discussion_r1310022657
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modemmanager/default.nix b/pkgs/tools/networking/modemmanager/default.nix
> @@ -93,6 +94,21 @@ stdenv.mkDerivation rec {
> [...]
> +      "03f0:4e1d" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1199";
> +      "105b:e0ab" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/105b";
> +      "1199:9079" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1199";
> +      "1eac:1001" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1eac";
> +      "2c7c:030a" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/2c7c";
> +      "413c:81a3" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1199";
> +      "413c:81a8" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1199";
> +    };

Please add a check to `passthru.tests` ensuring the code is kept in sync (see e. g. NetworkManager or fwupd packages).
