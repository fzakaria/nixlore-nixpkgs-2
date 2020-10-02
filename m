From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Fri, 02 Oct 2020 19:57:56 +0000
Message-ID: <98316.rc499023287@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r499023287
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gdm/default.nix b/pkgs/desktops/gnome-3/core/gdm/default.nix
> @@ -19,39 +44,55 @@ in
> [...]
> +  mesonFlags = [
> +    "-Dgdm-xsession=true"
> +    # TODO: Setup a default-path? https://gitlab.gnome.org/GNOME/gdm/-/blob/6fc40ac6aa37c8ad87c32f0b1a5d813d34bf7770/meson_options.txt#L6
> +    "-Dinitial-vt=7"
> +    "-Dudev-dir=${placeholder "out"}/lib/udev/rules.d"
> +    "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
> +    "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
> +    "-Dsysconfsubdir=${placeholder "out"}/etc"

This does not sound right, it should be `gdm` subdirectory under `/etc`. And we still need an (unfortunately non-upstreamable) patch for `sysconfdir_install` like Rygel or fwupd has.
