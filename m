From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baobab: Fix missing icons on KDE
Date: Wed, 10 Jun 2020 09:48:31 +0000
Message-ID: <90030.rc438000474@nixpkgs.nixlore.dev>
In-Reply-To: <90030.rc437995098@nixpkgs.nixlore.dev>
References: <90030@nixpkgs.nixlore.dev> <90030.rc437995098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90030#discussion_r438000474
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/baobab/default.nix b/pkgs/desktops/gnome-3/core/baobab/default.nix
> @@ -1,30 +1,54 @@
> [...]
> +    cp -r ../icons .
> +  '';
> +
> +  # Deletes traductions for Icon Entry in .desktop
> +  # And deletes the NotShowIn=KDE thing.
> +  postBuild = ''
> +    sed -i "/^Icon\[.*\].*$/d" data/org.gnome.baobab.desktop
> +    sed -i "/^NotShowIn=KDE;$/d" data/org.gnome.baobab.desktop

But I really find this unreasonable. If they don't wan't to see it, they just have to uninstall it. They can even  patch it and make their own baobab derivation with the NotShowIn entry.
