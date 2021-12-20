From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-desktop: make deterministic
Date: Mon, 20 Dec 2021 17:00:40 +0000
Message-ID: <151356.rc772528487@nixpkgs.nixlore.dev>
In-Reply-To: <151356.rc772509165@nixpkgs.nixlore.dev>
References: <151356@nixpkgs.nixlore.dev> <151356.rc772509165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151356#discussion_r772528487
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-desktop/default.nix
> @@ -75,6 +75,8 @@ stdenv.mkDerivation rec {
>    mesonFlags = [
>      "-Dgtk_doc=true"
>      "-Ddesktop_docs=false"
> +    "-Ddate_in_gnome_version=false"
> +    "-Dgnome_distributor=NixOS"

This is used for XML file serving as a data source to About panel of GNOME Control Center, displaying info about system. That is only relevant for gnome-desktop which contains the file.
