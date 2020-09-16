From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Wed, 16 Sep 2020 13:34:56 +0000
Message-ID: <97469.rc489441637@nixpkgs.nixlore.dev>
In-Reply-To: <97469.rc489335545@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev> <97469.rc489335545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#discussion_r489441637
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thermald/default.nix b/pkgs/tools/system/thermald/default.nix
> @@ -1,26 +1,48 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ autoconf automake libtool dbus dbus-glib libxml2 autoconf-archive ];
> -
> -  patchPhase = ''sed -e 's/upstartconfdir = \/etc\/init/upstartconfdir = $(out)\/etc\/init/' -i data/Makefile.am'';
> +  nativeBuildInputs = [
> +    gtk-doc

bingo, now I need to find out how to fix gtk-doc trying to download the docbook dtd.
