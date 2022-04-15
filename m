From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Fri, 15 Apr 2022 07:43:23 +0000
Message-ID: <161788.rc851121692@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r851121692
X-GitHub-Login: 06kellyjac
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

Is there a default libpwquality config it falls back on or would we want #158513 to configure /etc/security/pwquality.conf ? Or we could hard code some config with environment
