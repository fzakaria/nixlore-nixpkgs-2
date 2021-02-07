From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfuscate: init at unstable
Date: Sun, 07 Feb 2021 19:51:18 +0000
Message-ID: <112324.rc571679272@nixpkgs.nixlore.dev>
In-Reply-To: <112324.patch.2a5aeabfccc6@nixpkgs.nixlore.dev>
References: <112324@nixpkgs.nixlore.dev> <112324.patch.2a5aeabfccc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112324#discussion_r571679272
X-GitHub-Login: SuperSandro2000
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

```suggestion
  preBuild = ''
    patchShebangs build-aux/meson_post_install.py
  '';
```
