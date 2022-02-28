From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whitesur-gtk-theme: 2021-12-28 -> 2022-02-21
Date: Mon, 28 Feb 2022 12:39:15 +0000
Message-ID: <161277.rc815853410@nixpkgs.nixlore.dev>
In-Reply-To: <161277.rc815487273@nixpkgs.nixlore.dev>
References: <161277@nixpkgs.nixlore.dev> <161277.rc815487273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161277#discussion_r815853410
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/whitesur/default.nix b/pkgs/data/themes/whitesur/default.nix
> @@ -48,8 +70,21 @@ stdenv.mkDerivation rec {
> [...]
> +      ${toString (map (x: "--opacity " + x) opacityVariants)} \
> +      ${toString (map (x: "--theme " + x) themeVariants)} \
> +      ${lib.optionalString (nautilusSize != null) ("--size " + nautilusSize)} \
> +      ${lib.optionalString (panelOpacity != null) ("--panel-opacity " + panelOpacity)} \
> +      ${lib.optionalString (panelSize != null) ("--panel-size " + panelSize)} \
> +      --dest $out/share/themes
> +
> +    jdupes -L -r $out/share

Done.
