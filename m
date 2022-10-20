From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Thu, 20 Oct 2022 23:37:49 +0000
Message-ID: <196849.rc1001217810@nixpkgs.nixlore.dev>
In-Reply-To: <196849.patch.51e07dffd0dd@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev> <196849.patch.51e07dffd0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#discussion_r1001217810
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clutter/default.nix b/pkgs/development/libraries/clutter/default.nix
> @@ -19,12 +19,20 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ pkg-config gobject-introspection ];
> -  propagatedBuildInputs =
> -    [ libX11 libGL libGLU libXext libXfixes libXdamage libXcomposite libXi cogl pango
> -      atk json-glib gobject-introspection libxcb libinput libgudev libxkbcommon
> -    ];
> +  propagatedBuildInputs = [
> +    cogl pango atk json-glib gobject-introspection
> +  ] ++ lib.optionals stdenv.isLinux [

I think it would be better to use the condition `(!stdenv.isDarwin)`,  because most of our (even more) obscure platforms use X11 in some form.
