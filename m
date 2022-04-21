From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxpanel: switch to gtk3
Date: Thu, 21 Apr 2022 23:37:59 +0000
Message-ID: <169635.rc855665334@nixpkgs.nixlore.dev>
In-Reply-To: <169635.patch.48bec50545cb@nixpkgs.nixlore.dev>
References: <169635@nixpkgs.nixlore.dev> <169635.patch.48bec50545cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169635#discussion_r855665334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxpanel/default.nix b/pkgs/desktops/lxde/core/lxpanel/default.nix
> @@ -1,62 +1,67 @@
> [...]
> -    keybinder
> -    gtk2
> -    libX11
> -    libfm
> -    libwnck2
> -    libXmu
> -    libXpm
> +    (libfm.override { withGtk3 = true; })

That should be done in top-level to make sure we use the same libfm everywhere.
