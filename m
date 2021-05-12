From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gencfsm: 1.8.19 -> 1.9
Date: Wed, 12 May 2021 11:49:47 +0000
Message-ID: <122698.rc630968877@nixpkgs.nixlore.dev>
In-Reply-To: <122698.patch.c818dec738ba@nixpkgs.nixlore.dev>
References: <122698@nixpkgs.nixlore.dev> <122698.patch.c818dec738ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122698#discussion_r630968877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gencfsm/default.nix b/pkgs/tools/security/gencfsm/default.nix
> @@ -1,21 +1,22 @@
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ autoconf automake intltool libtool vala glib encfs
> -    gtk3 libgnome-keyring libgee xorg.libSM xorg.libICE
> -    wrapGAppsHook gobject-introspection  ];
> +  nativeBuildInputs = [ autoconf automake intltool libtool pkg-config vala
> +                        wrapGAppsHook ];
> +  buildInputs = [ glib encfs gtk3 libgee xorg.libSM xorg.libICE
> +                  gobject-introspection libsecret ];

```suggestion
  buildInputs = [
    glib
    encfs
    gtk3
    libgee
    xorg.libSM
    xorg.libICE
    gobject-introspection
    libsecret
  ];
```
