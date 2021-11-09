From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Tue, 09 Nov 2021 22:19:24 +0000
Message-ID: <144411.rc746090049@nixpkgs.nixlore.dev>
In-Reply-To: <144411.rc741904662@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev> <144411.rc741904662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#discussion_r746090049
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix b/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "desktop-widget";
> +    rev = "1652fc89aa16dcf652422c4c3dfe1095e6286b7d";
> +    sha256 = "sha256-QBQBtBSj+J87yAQhYMOrJTUCee3ebJhVc4Y/7EyBDes=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {

This is because `pop-desktop-widget` uses a `Makefile` execute Cargo
