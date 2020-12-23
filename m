From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam: add udev rules
Date: Wed, 23 Dec 2020 20:01:16 +0000
Message-ID: <107481.rc548189985@nixpkgs.nixlore.dev>
In-Reply-To: <107481.patch.05cd7ed44457@nixpkgs.nixlore.dev>
References: <107481@nixpkgs.nixlore.dev> <107481.patch.05cd7ed44457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107481#discussion_r548189985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
> @@ -27,6 +27,12 @@ in stdenv.mkDerivation {
>        chmod +x $out/bin/steamdeps
>      ''}
>  
> +    # install udev rules
> +    mkdir -p $out/etc/udev/rules.d/
> +    cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
> +    substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
> +      --replace "/bin/sh" "${bash}/bin/bash"

Do you think it is safe to replace sh with bash?
