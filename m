From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 02 Mar 2022 03:03:00 +0000
Message-ID: <161003.rc817309723@nixpkgs.nixlore.dev>
In-Reply-To: <161003.rc817289189@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.rc817289189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r817309723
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

Yeah I mean we should resize the 48x48 desktop icons to 32x32 for use on macOS, just so we at least have an icon, even if it's going to be all blurry, instead of an empty icon.
