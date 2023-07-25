From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: init at 0.14.91
Date: Tue, 25 Jul 2023 09:53:09 +0000
Message-ID: <245149.rc1273291916@nixpkgs.nixlore.dev>
In-Reply-To: <245149.patch.36034191ac13@nixpkgs.nixlore.dev>
References: <245149@nixpkgs.nixlore.dev> <245149.patch.36034191ac13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245149#discussion_r1273291916
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ meson ninja cmake pkg-config
> +                        desktop-file-utils shared-mime-info
> +                        makeWrapper ];
> +  buildInputs = [ glib gtk3 libxml2 libxslt libgda
> +                  gsettings-desktop-schemas ];
> +

```suggestion
  nativeBuildInputs = [ 
    desktop-file-utils
    cmake
    makeWrapper
    meson
    ninja
    pkg-config
    shared-mime-info
  ];

  buildInputs = [ 
    libgda
    libxml2 
    libxslt
    glib
    gsettings-desktop-schemas
    gtk3 
  ];

```
