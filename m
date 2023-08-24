From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-wifi-hotspot: remove TKIP usage in create_ap
Date: Thu, 24 Aug 2023 20:24:35 +0000
Message-ID: <251191.rc1304828886@nixpkgs.nixlore.dev>
In-Reply-To: <251191.patch.8df6374b0180@nixpkgs.nixlore.dev>
References: <251191@nixpkgs.nixlore.dev> <251191.patch.8df6374b0180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251191#discussion_r1304828886
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix b/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
> @@ -61,6 +61,13 @@ stdenv.mkDerivation rec {
>        --replace "/usr" "$out"
>    '';
>  
> +  # Since TKIP is deprecated in hostapd, we need to modify create_ap to not use it
> +  # See: https://github.com/NixOS/nixpkgs/commit/4bec3f204362fa22a0740c8a572ffef3b322596d
> +  preBuild = ''

nit: Why `preBuild` and not `postPatch`?
