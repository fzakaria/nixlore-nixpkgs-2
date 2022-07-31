From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Sun, 31 Jul 2022 09:57:04 +0000
Message-ID: <176839.rc933960009@nixpkgs.nixlore.dev>
In-Reply-To: <176839.rc933927405@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.rc933927405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r933960009
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
> @@ -45,9 +48,33 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
> +  postInstall = ''
> +    for f in $out/lib/udev/rules.d/*.rules;
> +    do
> +      substituteInPlace $f \
> +        --replace "lib/firmware" "$out/lib/firmware"
>      done

Is `$out` defined at that point?
