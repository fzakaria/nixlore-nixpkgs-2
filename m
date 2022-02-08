From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] easyeffects: 6.1.3 -> 6.2.3
Date: Tue, 08 Feb 2022 16:28:10 +0000
Message-ID: <158626.rc801824612@nixpkgs.nixlore.dev>
In-Reply-To: <158626.patch.2798d25038ce@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev> <158626.patch.2798d25038ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626#discussion_r801824612
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
> @@ -69,14 +70,15 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    postPatch = ''
>      chmod +x meson_post_install.py
>      patchShebangs meson_post_install.py
>      # https://github.com/wwmm/easyeffects/pull/1205
> -    substituteInPlace meson_post_install.py --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"
> +    # substituteInPlace meson_post_install.py --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"

You can just drop this. This change was merged in 6.1.4.
