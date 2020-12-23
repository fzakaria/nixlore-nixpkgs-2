From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam: add udev rules
Date: Wed, 23 Dec 2020 21:56:55 +0000
Message-ID: <107481.rc548274385@nixpkgs.nixlore.dev>
In-Reply-To: <107481.rc548189985@nixpkgs.nixlore.dev>
References: <107481@nixpkgs.nixlore.dev> <107481.rc548189985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107481#discussion_r548274385
X-GitHub-Login: jonringer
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

and on NixOS:
```
$ realpath /bin/sh
/nix/store/j37555sj2w3xsql3f8qrwbaim7pv67hg-bash-interactive-4.4-p23/bin/bash
```
