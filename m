From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Tue, 07 Mar 2023 19:01:33 +0000
Message-ID: <219166.rc1128413825@nixpkgs.nixlore.dev>
In-Reply-To: <219166.rc1127268498@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev> <219166.rc1127268498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#discussion_r1128413825
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
> @@ -1,33 +1,101 @@
> [...]
> +let
> +  makeWrapperArgs = builtins.concatStringsSep " " ([
> +    "--set" "GDK_PIXBUF_MODULE_FILE" "${librsvg}/${gdk-pixbuf.moduleDir}.cache"
> +    "--prefix" "GIO_EXTRA_MODULES" ":" "${lib.getLib dconf}/lib/gio/modules"
> +    "--prefix" "XDG_DATA_DIRS" ":" "${unwrapped.gtk3}/share/gsettings-schemas/${unwrapped.gtk3.name}"
> +    "--prefix" "XDG_DATA_DIRS" ":" "$out/share"
> +    "--prefix" "XDG_DATA_DIRS" ":" "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
> +    "--prefix" "XDG_DATA_DIRS" ":" "${hicolor-icon-theme}/share"

> Does makeWrapper generate less shell if we combine this?

Yes. But on the other hand, reading the generated wrapper is easier IMO when each environment variable has it's own 5 lines of shell variables assignments. If the maintainer prefers these environment variables combined, I won't mind change it.
