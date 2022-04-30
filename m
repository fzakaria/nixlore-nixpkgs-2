From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Sat, 30 Apr 2022 17:28:03 +0000
Message-ID: <170952.rc862378869@nixpkgs.nixlore.dev>
In-Reply-To: <170952.rc862346853@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.rc862346853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r862378869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalld/default.nix b/pkgs/applications/networking/firewalld/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  ] ++ lib.optionals withGui [
> +    gobject-introspection
> +    gtk3
> +    libnotify
> +    pythonPath
> +  ];
> +
> +  pythonPath = python3.withPackages (ps: with ps; [

Changing that later. Without that the dbus directory is not merged and it can't import the pyqt5 dbus shared object.
