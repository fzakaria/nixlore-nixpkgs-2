From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Sun, 31 Jul 2022 05:21:46 +0000
Message-ID: <176839.rc933927265@nixpkgs.nixlore.dev>
In-Reply-To: <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r933927265
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
> @@ -45,9 +48,33 @@ stdenv.mkDerivation rec {
> [...]
> -      substituteInPlace $f --replace "/lib/firmware" "lib/firmware"
> +      substituteInPlace $f \
> +        --replace "/lib/udev/rules.d" "lib/udev/rules.d" \
> +        --replace "/etc/udev/rules.d" "lib/udev/rules.d" \
> +        --replace "/lib/firmware" "lib/firmware" \
> +        --replace "/sbin/fxload" "${fxload}/bin/fxload" \
> +        --replace "/bin/sleep" "${coreutils}/bin/sleep" \
> +        --replace "/bin/sh" "${bash}/bin/sh" \

Ditto.
