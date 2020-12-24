From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update packages to Qt 5.15 for KDE Frameworks 5.76
Date: Thu, 24 Dec 2020 13:50:37 +0000
Message-ID: <107527.rc548535798@nixpkgs.nixlore.dev>
In-Reply-To: <107527.patch.266a6b296833@nixpkgs.nixlore.dev>
References: <107527@nixpkgs.nixlore.dev> <107527.patch.266a6b296833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107527#discussion_r548535798
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20623,12 +20623,12 @@ in
> [...]
> -  calligra = libsForQt514.callPackage ../applications/office/calligra {
> +  calligra = libsForQt5.callPackage ../applications/office/calligra {
>      openjpeg = openjpeg_1;
>      poppler = poppler_0_61.override {
>        qt5Support = true;
>        # Must be using the same qt version as calligra itself.
> -      qtbase = qt514.qtbase;
> +      inherit (qt515) qtbase;

Don't we want just `qt5` here?
