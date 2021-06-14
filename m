From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retro-gtk: init at 1.0.2
Date: Mon, 14 Jun 2021 17:46:28 +0000
Message-ID: <124168.rc651152103@nixpkgs.nixlore.dev>
In-Reply-To: <124168.rc647755178@nixpkgs.nixlore.dev>
References: <124168@nixpkgs.nixlore.dev> <124168.rc647755178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124168#discussion_r651152103
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/retro-gtk/default.nix b/pkgs/development/libraries/retro-gtk/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    meson cmake pkg-config vala gtk-doc ninja
> +  ];
> +
> +  buildInputs = [
> +     epoxy glib gtk3 libpulseaudio libsamplerate gobject-introspection

if I don't add it, I get:

```
Configuring retro-gtk-version.h using configuration
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency gobject-introspection-1.0 found: NO (tried pkgconfig)

retro-gtk/meson.build:142:2: ERROR: Dependency "gobject-introspection-1.0" not found, tried pkgconfig
```

So I moved it to `nativeBuildInputs`.
