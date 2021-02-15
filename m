From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-session: Fix 2 minute shutdown delay
Date: Mon, 15 Feb 2021 03:00:41 +0000
Message-ID: <113171.rc575919075@nixpkgs.nixlore.dev>
In-Reply-To: <113171.patch.70cf0705f614@nixpkgs.nixlore.dev>
References: <113171@nixpkgs.nixlore.dev> <113171.patch.70cf0705f614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113171#discussion_r575919075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-session/default.nix b/pkgs/desktops/gnome-3/core/gnome-session/default.nix
> @@ -21,6 +22,10 @@ stdenv.mkDerivation rec {
>        grep = "${gnugrep}/bin/grep";
>        bash = "${bash}/bin/bash";
>      })
> +    (fetchpatch {

```suggestion
    # Fixes 2 minutes delay at poweroff.
    # https://gitlab.gnome.org/GNOME/gnome-session/issues/74
    (fetchpatch {
```
