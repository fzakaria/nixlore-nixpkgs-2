From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 02 Mar 2022 03:05:38 +0000
Message-ID: <161003.rc817310785@nixpkgs.nixlore.dev>
In-Reply-To: <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.patch.8a2fdda9381c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r817310785
X-GitHub-Login: uri-canva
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

Sorry I wasn't clear, I didn't mean add a `48x48` icon size to the output of this, I meant support `48x48` as an input, since there's going to be desktop files for which that size is the only one available.
