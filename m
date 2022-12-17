From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Xfce 4.18
Date: Sat, 17 Dec 2022 14:41:48 +0000
Message-ID: <206282.rc1051411809@nixpkgs.nixlore.dev>
In-Reply-To: <206282.patch.1b845e3e84c7@nixpkgs.nixlore.dev>
References: <206282@nixpkgs.nixlore.dev> <206282.patch.1b845e3e84c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206282#discussion_r1051411809
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
> @@ -44,9 +44,9 @@ let unwrapped = mkXfceDerivation {
> [...]
>    ];
>  
> -  patches = [
> -    ./thunarx_plugins_directory.patch
> -  ];
> +  configureFlags = [ "--with-custom-thunarx-dirs-enabled" ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${libxfce4ui.dev}/include/xfce4";

Not a change request: *I am quite curious in why this is now needed and I just filed https://gitlab.xfce.org/xfce/thunar/-/issues/972 (edit: also [filed](https://gitlab.xfce.org/apps/xfce4-terminal/-/issues/224) one for `xfce4-terminal`)* :thinking:
