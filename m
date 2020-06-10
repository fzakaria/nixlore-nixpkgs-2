From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baobab: Fix missing icons on KDE
Date: Wed, 10 Jun 2020 09:46:05 +0000
Message-ID: <90030.rc437998981@nixpkgs.nixlore.dev>
In-Reply-To: <90030.rc437995098@nixpkgs.nixlore.dev>
References: <90030@nixpkgs.nixlore.dev> <90030.rc437995098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90030#discussion_r437998981
X-GitHub-Login: jtojnar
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

I think the reasoning is ridiculous and we should remove [this line](https://gitlab.gnome.org/GNOME/baobab/-/blob/328795a2674a3db9e36937c7203b1c61af1a6db6/data/org.gnome.baobab.desktop.in#L15) upstream.

I do not see the other changes as necessary, though.
