From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfuscate: init at unstable
Date: Sat, 04 Dec 2021 11:49:02 +0000
Message-ID: <112324.rc762418412@nixpkgs.nixlore.dev>
In-Reply-To: <112324.rc571679272@nixpkgs.nixlore.dev>
References: <112324@nixpkgs.nixlore.dev> <112324.rc571679272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112324#discussion_r762418412
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obfuscate/default.nix b/pkgs/applications/misc/obfuscate/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    gdk-pixbuf
> +  ];
> +
> +  buildPhase = ''
> +    patchShebangs build-aux/meson_post_install.py
> +    mesonConfigurePhase
> +    ninjaBuildPhase
> +  '';

The project uses meson to build the rust code and so this hackery is necesarry to override the rust hooks
