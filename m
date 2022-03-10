From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrap-gapps-hook: don't add data directories of icon dependencies into XDG_DATA_DIRS
Date: Thu, 10 Mar 2022 23:43:43 +0000
Message-ID: <163623.rc824271741@nixpkgs.nixlore.dev>
In-Reply-To: <163623.patch.802c818d3f3a@nixpkgs.nixlore.dev>
References: <163623@nixpkgs.nixlore.dev> <163623.patch.802c818d3f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163623#discussion_r824271741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
> @@ -40,12 +40,6 @@ Unlike other libraries mentioned in this section, GdkPixbuf only supports a sing
>  
>  `gdk-pixbuf` contains [a setup hook](#ssec-gnome-hooks-gdk-pixbuf) that sets `GDK_PIXBUF_MODULE_FILE` from dependencies but as mentioned in further section, it is pretty limited. Loaders should propagate this setup hook.
>  
> -### Icons {#ssec-gnome-icons}

We definitely want to retain this section, since it explains how icon themes work. We will want to change `pass it to our wrapper` to something like ``add their datadirs to `XDG_ICON_DIRS` environment variable (this is Nixpgks specific, not actually a XDG standard variable)``.
