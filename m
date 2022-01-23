From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: optional Wayland support
Date: Sun, 23 Jan 2022 03:12:24 +0000
Message-ID: <156117.rc790208516@nixpkgs.nixlore.dev>
In-Reply-To: <156117.patch.fa74c63bdc10@nixpkgs.nixlore.dev>
References: <156117@nixpkgs.nixlore.dev> <156117.patch.fa74c63bdc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156117#discussion_r790208516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29380,9 +29380,13 @@ with pkgs;
> [...]
> -
>    vlc_qt5 = vlc;
>  
> +  vlc_wayland = vlc.override {
> +    withQt5 = true;
> +    waylandSupport = true;
> +  };
> +

This shouldn't be done unless necessary. wayland support is not complete but it is better than nothing.
