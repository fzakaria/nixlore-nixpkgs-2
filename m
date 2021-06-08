From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retro-gtk: init at 1.0.2
Date: Tue, 08 Jun 2021 20:00:20 +0000
Message-ID: <124168.rc647753808@nixpkgs.nixlore.dev>
In-Reply-To: <124168.patch.bf2a58483d07@nixpkgs.nixlore.dev>
References: <124168@nixpkgs.nixlore.dev> <124168.patch.bf2a58483d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124168#discussion_r647753808
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/retro-gtk/default.nix b/pkgs/development/libraries/retro-gtk/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/retro-gtk/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "1lnb7dwcj3lrrvdzd85dxwrlid28xf4qdbrgfjyg1wn1z6sv063i";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson cmake pkg-config vala gtk-doc ninja

Are you sure `cmake` is needed? Meson supports it for finding dependencies but typically, `pkg-config` will be sufficient.
