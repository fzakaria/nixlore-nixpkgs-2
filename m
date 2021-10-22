From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross improvements
Date: Fri, 22 Oct 2021 07:48:20 +0000
Message-ID: <142415.rc734311272@nixpkgs.nixlore.dev>
In-Reply-To: <142415.rc734248625@nixpkgs.nixlore.dev>
References: <142415@nixpkgs.nixlore.dev> <142415.rc734248625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142415#discussion_r734311272
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -106,6 +106,9 @@ stdenv.mkDerivation rec {
>      # Fix thumbnailer path
>      sed -e "s#@bindir@\(/gdk-pixbuf-thumbnailer\)#${gdk-pixbuf}/bin\1#g" \
>          -i gdk-pixbuf-loader/librsvg.thumbnailer.in
> +
> +    # 'error: linker `cc` not found' when cross-compiling
> +    export RUSTFLAGS="-Clinker=$CC"

@alyssais Any idea if this is related? https://github.com/NixOS/nixpkgs/pull/136231#discussion_r698823182
