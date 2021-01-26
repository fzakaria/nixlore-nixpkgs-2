From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Tue, 26 Jan 2021 14:09:59 +0000
Message-ID: <109585.rc564537483@nixpkgs.nixlore.dev>
In-Reply-To: <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r564537483
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1fks2rrrb62ybzn8gqan5swcgksrb579vk37bx4xpwkc552dz2z2";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons/
> +    rm README.md
> +    cp -r ${src} $out/share/icons/${pname}

Do not copy `${src}` directly, because it is read only and it will be needed write  permission in order to generate the cache.

```suggestion
    cp -r * $out/share/icons/oomox-gruvbox-dark
    gtk-update-icon-cache $out/share/icons/oomox-gruvbox-dark
```
