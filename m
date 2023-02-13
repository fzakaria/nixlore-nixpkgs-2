From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use optionalString
Date: Mon, 13 Feb 2023 20:52:54 +0000
Message-ID: <214996.rc1105004359@nixpkgs.nixlore.dev>
In-Reply-To: <214996.rc1103906912@nixpkgs.nixlore.dev>
References: <214996@nixpkgs.nixlore.dev> <214996.rc1103906912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214996#discussion_r1105004359
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/distcc/default.nix b/pkgs/development/tools/misc/distcc/default.nix
> @@ -27,10 +27,10 @@ let
> [...]
> -                            ${if static then "LDFLAGS=-static" else ""}
> -                            --with${if static == true || popt == null then "" else "out"}-included-popt
> -                            --with${if avahi != null then "" else "out"}-avahi
> -                            --with${if gtk3 != null then "" else "out"}-gtk
> +                            ${lib.optionalString static "LDFLAGS=-static"}
> +                            --with${lib.optionalString (static != true && popt != null) "out"}-included-popt
> +                            --with${lib.optionalString (avahi == null) "out"}-avahi
> +                            --with${lib.optionalString (gtk3 == null) "out"}-gtk

thanks did not know this. is fixed
