From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 02 Mar 2022 02:06:17 +0000
Message-ID: <161003.rc817289189@nixpkgs.nixlore.dev>
In-Reply-To: <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r817289189
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -10,31 +10,147 @@ getDesktopParam() {
> [...]
> +# icons are synthesized from SVG or rescaled from existing ones (when within the size threshold).
> +convertIconTheme() {
> +    local -r out=$1
> +    local -r sharePath=$2
> +    local -r iconName=$3
> +    local -r theme=${4:-hicolor}
> +
> +    local -ra iconSizes=(16 32 128 256 512)

These are the sizes documented in https://developer.apple.com/design/human-interface-guidelines/macos/icons-and-images/app-icon/, but in https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html
> Minimally you should install a 48x48 icon in the hicolor theme. This means installing a PNG file in $prefix/share/icons/hicolor/48x48/apps.

implies there might be apps that only have a 48x48 icon, so we should use that if we can't find any of the more compatible sizes. Can be done in a follow up.
