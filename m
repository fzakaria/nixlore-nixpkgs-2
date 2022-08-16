From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: compile schema
Date: Tue, 16 Aug 2022 14:03:45 +0000
Message-ID: <186965.rc946820498@nixpkgs.nixlore.dev>
In-Reply-To: <186965.patch.d14d17e0f103@nixpkgs.nixlore.dev>
References: <186965@nixpkgs.nixlore.dev> <186965.patch.d14d17e0f103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186965#discussion_r946820498
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynotificationcenter/default.nix b/pkgs/applications/misc/swaynotificationcenter/default.nix
> @@ -30,15 +32,43 @@ stdenv.mkDerivation rec {
> [...]
> +    librsvg
> +    # systemd # ends with broken permission
> +  ];
>  
> -  buildInputs = [ dbus dbus-glib gdk-pixbuf glib gtk-layer-shell gtk3 json-glib libhandy librsvg ];
> +  postInstall = ''
> +    glib-compile-schemas "$out"/share/glib-2.0/schemas
> +  '';

Typically, we patch the `postinstall.py` (or the equivalent) that is usually part of meson/gtk projects.

```nix
postPatch = ''
  chmod +x build-aux/meson/postinstall.py
  # Requires python3 in nativeBuildInputs
  patchShebangs build-aux/meson/postinstall.py
'';
```

This pattern is used in many other packages.

*update*: the project had a commit after the 0.6.3 release (the latest atm) that now correctly runs the post-install script.
