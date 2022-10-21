From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Fri, 21 Oct 2022 23:05:39 +0000
Message-ID: <196849.rc1002246869@nixpkgs.nixlore.dev>
In-Reply-To: <196849.patch.51e07dffd0dd@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev> <196849.patch.51e07dffd0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#discussion_r1002246869
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clutter/default.nix b/pkgs/development/libraries/clutter/default.nix
> @@ -19,12 +19,20 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ gtk3 ];
>    nativeBuildInputs = [ pkg-config gobject-introspection ];
> -  propagatedBuildInputs =
> -    [ libX11 libGL libGLU libXext libXfixes libXdamage libXcomposite libXi cogl pango
> -      atk json-glib gobject-introspection libxcb libinput libgudev libxkbcommon
> -    ];
> +  propagatedBuildInputs = [
> +    cogl pango atk json-glib gobject-introspection

While changing this, could you please make the dependencies one per line so that we do not have to introduce another diff mess in the future?
