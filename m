From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: changed updateScript
Date: Wed, 12 May 2021 11:20:36 +0000
Message-ID: <122701.rc630951167@nixpkgs.nixlore.dev>
In-Reply-To: <122701.patch.424a3e8b3c45@nixpkgs.nixlore.dev>
References: <122701@nixpkgs.nixlore.dev> <122701.patch.424a3e8b3c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122701#discussion_r630951167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/games/aisleriot/default.nix b/pkgs/desktops/gnome/games/aisleriot/default.nix
> @@ -61,9 +61,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    passthru = {
> -    updateScript = gnome.updateScript {
> -      packageName = pname;
> -      attrPath = "gnome.${pname}";
> +    updateScript = nix-update-script {
> +      attrPath = pname;

The attribute is still in the gnome namespace.
