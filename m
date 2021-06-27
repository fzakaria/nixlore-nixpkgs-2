From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flat-remix-gnome: init at 20210623
Date: Sun, 27 Jun 2021 08:44:48 +0000
Message-ID: <128278.rc659286271@nixpkgs.nixlore.dev>
In-Reply-To: <128278.patch.d100db04d441@nixpkgs.nixlore.dev>
References: <128278@nixpkgs.nixlore.dev> <128278.patch.d100db04d441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128278#discussion_r659286271
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/flat-remix-gnome/default.nix b/pkgs/data/themes/flat-remix-gnome/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installPhase = ''
> +    # https://github.com/daniruiz/flat-remix-gnome/blob/20210623/Makefile#L50
> +    mkdir -p $out/share/gnome-shell/
> +    touch $out/share/gnome-shell/gnome-shell-theme.gresource
> +
> +    make install PREFIX=$out
> +    rm $out/share/gnome-shell/gnome-shell-theme.gresource.old
> +  '';


```suggestion
  preInstall = ''
    # https://github.com/daniruiz/flat-remix-gnome/blob/20210623/Makefile#L50
    mkdir -p $out/share/gnome-shell/
    touch $out/share/gnome-shell/gnome-shell-theme.gresource
  '';
  
  postInstall = ''
    rm $out/share/gnome-shell/gnome-shell-theme.gresource.old
  '';
```

You can get a detail from [default intall phase in generic builder](https://github.com/NixOS/nixpkgs/blob/6ba632c2a442082f353bf2d7028fda11a888d099/pkgs/stdenv/generic/setup.sh#L1094-L1099)
