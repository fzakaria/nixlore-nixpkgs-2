From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retro-gtk: init at 1.0.2
Date: Mon, 24 May 2021 09:29:56 +0000
Message-ID: <124168.rc637813845@nixpkgs.nixlore.dev>
In-Reply-To: <124168.patch.bf2a58483d07@nixpkgs.nixlore.dev>
References: <124168@nixpkgs.nixlore.dev> <124168.patch.bf2a58483d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124168#discussion_r637813845
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/retro-gtk/default.nix b/pkgs/development/libraries/retro-gtk/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/retro-gtk/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "1lnb7dwcj3lrrvdzd85dxwrlid28xf4qdbrgfjyg1wn1z6sv063i";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson cmake pkg-config epoxy glib gtk3 libpulseaudio libsamplerate gobject-introspection vala gtk-doc ninja

Build tools should go to `nativeBuildInputs`. Runtime dependencies to `buildInputs`.

https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
