From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 17 Apr 2022 15:43:59 +0000
Message-ID: <161788.rc851772954@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc851121692@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc851121692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r851772954
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -10,15 +11,26 @@ mkDerivation rec {
> [...]
> +  ];
> +
>    nativeBuildInputs = [ cmake extra-cmake-modules ];
>    buildInputs = [
>      boost kparts.dev kpmcore.out kservice.dev
> -    libatasmart libxcb libyamlcpp parted polkit-qt python qtbase
> -    qtquickcontrols qtsvg qttools qtwebengine.dev util-linux
> +    libatasmart libxcb libyamlcpp libpwquality parted polkit-qt python

Currently the configuration included with libpwquality is completely commented out, so default values are used, see https://www.mankier.com/5/pwquality.conf. From the testing I've done they seem to be pretty sane
