From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.0.4 -> 5.0.5
Date: Mon, 08 Mar 2021 08:43:22 +0000
Message-ID: <115386.rc589252390@nixpkgs.nixlore.dev>
In-Reply-To: <115386.patch.7323852cf206@nixpkgs.nixlore.dev>
References: <115386@nixpkgs.nixlore.dev> <115386.patch.7323852cf206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115386#discussion_r589252390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
> @@ -19,23 +20,25 @@
> [...]
> -    sha256 = "sha256-+BzXbZyzC3fvLqysufblk0zK9fAg5jslVdm/v3jz4B4=";
> +    sha256 = "sha256-rP0L7D7VdbNSmwQhnS5tvQT4FS3qpOnuBTQQp82O5fE=";
>    };
>  
>    cmakeFlags = [
>      "-DGOBJECT_INTROSPECTION_GIRDIR=share/gir-1.0"
>      "-DGOBJECT_INTROSPECTION_TYPELIBDIR=lib/girepository-1.0"
> +    "-DCMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES=${glib.dev}/include/gio-unix-2.0"

```suggestion
    "-DCMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES=${lib.getDev glib}/include/gio-unix-2.0"
```
