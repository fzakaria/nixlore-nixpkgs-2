From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf1: init at 1.100.14
Date: Sat, 11 Mar 2023 16:36:05 +0000
Message-ID: <220665.rc1133117659@nixpkgs.nixlore.dev>
In-Reply-To: <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
References: <220665@nixpkgs.nixlore.dev> <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220665#discussion_r1133117659
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf1/default.nix b/pkgs/applications/misc/polar-bookshelf1/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    mv opt/Polar\ Bookshelf/* $out/share/polar-bookshelf
> +    mv $out/share/polar-bookshelf/*.so $out/lib
> +    mv usr/share/* $out/share/
> +    ln -s $out/share/polar-bookshelf/polar-bookshelf $out/bin/polar-bookshelf
> +    # Correct desktop file `Exec`
> +    substituteInPlace $out/share/applications/polar-bookshelf.desktop \
> +      --replace "/opt/Polar Bookshelf/polar-bookshelf" "$out/bin/polar-bookshelf"
> +  '';

```suggestion
  installPhase = ''
    mkdir -p $out/share/polar-bookshelf $out/bin $out/lib
    mv opt/Polar\ Bookshelf/* $out/share/polar-bookshelf
    mv $out/share/polar-bookshelf/*.so $out/lib
    mv usr/share/* $out/share/
    ln -s $out/share/polar-bookshelf/polar-bookshelf $out/bin/polar-bookshelf
  '';
  
  postFixup = ''
    # Correct desktop file `Exec`
    substituteInPlace $out/share/applications/polar-bookshelf.desktop \
      --replace "/opt/Polar Bookshelf/polar-bookshelf" "$out/bin/polar-bookshelf"
  '';
```
