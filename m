From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Thu, 04 Mar 2021 02:33:08 +0000
Message-ID: <114436.rc586998705@nixpkgs.nixlore.dev>
In-Reply-To: <114436.rc583781079@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev> <114436.rc583781079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#discussion_r586998705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [ gnome-icon-theme hicolor-icon-theme ];
> +
> +  dontDropIconThemeCache = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons/${pname}
> +    cp -r * $out/share/icons/${pname}/
> +    gtk-update-icon-cache $out/share/icons/${pname} || true

Why does it fail? It shouldn't fail and we don't want to hide the failure. It might be that you need to add a -f.
