From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Sun, 23 Oct 2022 13:40:09 +0000
Message-ID: <182580.rc1002712347@nixpkgs.nixlore.dev>
In-Reply-To: <182580.patch.16f0d689deae@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev> <182580.patch.16f0d689deae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#discussion_r1002712347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
> @@ -38,15 +41,23 @@ mkDerivation rec {
> [...]
> +  ] ++ lib.optionals (!useQt6) [
> +    adwaita-qt
> +  ] ++ lib.optionals useQt6 [
> +    adwaita-qt6
> +    qtwayland
>    ];
>  
> +  dontWrapQtApps = true;

The same comment should go here as well.
