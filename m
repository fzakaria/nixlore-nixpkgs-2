From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 02 Mar 2022 03:21:47 +0000
Message-ID: <161003.rc817316386@nixpkgs.nixlore.dev>
In-Reply-To: <161003.rc817310785@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.rc817310785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r817316386
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -10,31 +10,156 @@ getDesktopParam() {
> [...]
> +# icons are synthesized from SVG or rescaled from existing ones (when within the size threshold).
> +convertIconTheme() {
> +    local -r out=$1
> +    local -r sharePath=$2
> +    local -r iconName=$3
> +    local -r theme=${4:-hicolor}
> +
> +    local -ra iconSizes=(16 32 48 128 256 512)

That’s what this change does. `findIcon` will return a 1x scale 48x48 icon if it finds one. There’s no harm including it in the output if it’s found along with other sizes. macOS will use an appropriate size when it displays the icon.
