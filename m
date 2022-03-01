From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Tue, 01 Mar 2022 13:13:28 +0000
Message-ID: <157087.rc816755836@nixpkgs.nixlore.dev>
In-Reply-To: <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r816755836
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    terminal = false;
> +  };
> +
> +  postInstallPhase = ''
> +      # Make a desktop item
> +      mkdir -p $out/share/icons/ $out/share/applications/
> +    cp ../data/images/logo.png $out/share/icons/hdrmerge.png
> +      cp ${desktopItem}/share/applications/* $out/share/applications/

You can use `$desktopItem` (changing Nix → bash interpolation) since you declared `desktopItem` inside the `mkDerivation` arguments instead of a `let .. in`.
