From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix cross
Date: Fri, 27 Nov 2020 11:04:06 +0000
Message-ID: <105103.rc531533819@nixpkgs.nixlore.dev>
In-Reply-To: <105103.patch.f9e945e0c37e@nixpkgs.nixlore.dev>
References: <105103@nixpkgs.nixlore.dev> <105103.patch.f9e945e0c37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105103#discussion_r531533819
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -26,6 +41,10 @@ in stdenv.mkDerivation rec {
>        url = "https://gitlab.freedesktop.org/wayland/wayland/-/commit/e53e0edf0f892670f3e8c5dd527b3bb22335d32d.patch";
>        sha256 = "15sbhi86m9k72lsj56p7zr20ph2b0y4svl639snsbafn2ir1zdb2";
>      })
> +    (substituteAll {
> +      src = ./0001-add-placeholder-for-nm.patch;
> +      nm = "${stdenv.cc.targetPrefix}nm";
> +    })

That's neat :) I didn't know we had that function.
