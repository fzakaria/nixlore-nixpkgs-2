From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baobab: Fix missing icons on KDE
Date: Wed, 10 Jun 2020 09:38:20 +0000
Message-ID: <90030.rc437994181@nixpkgs.nixlore.dev>
In-Reply-To: <90030.patch.d58823e85a35@nixpkgs.nixlore.dev>
References: <90030@nixpkgs.nixlore.dev> <90030.patch.d58823e85a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90030#discussion_r437994181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/baobab/default.nix b/pkgs/desktops/gnome-3/core/baobab/default.nix
> @@ -1,30 +1,54 @@
> [...]
> +  postPatch = ''
> +    cp -r ../icons .
> +  '';
> +
> +  # Deletes traductions for Icon Entry in .desktop
> +  # And deletes the NotShowIn=KDE thing.
> +  postBuild = ''
> +    sed -i "/^Icon\[.*\].*$/d" data/org.gnome.baobab.desktop

What is wrong with translations? Translators are explicitly told not to translate the icon names. It would only be used for RTL icon if applicable.
