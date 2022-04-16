From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmask-vpn: install the app's icon
Date: Sat, 16 Apr 2022 23:03:27 +0000
Message-ID: <168904.rc851680005@nixpkgs.nixlore.dev>
In-Reply-To: <168904.patch.c3a4fdcac233@nixpkgs.nixlore.dev>
References: <168904@nixpkgs.nixlore.dev> <168904.patch.c3a4fdcac233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168904#discussion_r851680005
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -78,6 +78,9 @@ buildGoModule rec {
>      substituteInPlace providers/vendor.conf \
>        --replace "provider = riseup" "provider = ${provider}"
>  
> +    substituteInPlace $out/share/applications/${provider}-vpn.desktop \

`$out` is not created yet when in `postPatch`, so this does not work, instead try to substitute in `branding/templates/debian/app.desktop-template`
