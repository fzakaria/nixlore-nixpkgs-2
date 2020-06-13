From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playerctl: enable bash completions
Date: Sat, 13 Jun 2020 01:11:34 +0000
Message-ID: <90209.rc439695026@nixpkgs.nixlore.dev>
In-Reply-To: <90209.patch.c539d7c1c7dd@nixpkgs.nixlore.dev>
References: <90209@nixpkgs.nixlore.dev> <90209.patch.c539d7c1c7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90209#discussion_r439695026
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/playerctl/default.nix b/pkgs/tools/audio/playerctl/default.nix
> @@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ meson ninja pkgconfig gtk-doc docbook_xsl gobject-introspection ];
>    buildInputs = [ glib ];
>  
> +  mesonFlags = [ "-Dbash-completions=true" ];
> +
> +  PKG_CONFIG_BASH_COMPLETION_COMPLETIONSDIR= "${placeholder "out"}/share/bash-completion/completions";

is this line necessary? I get the same output without it
