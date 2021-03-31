From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell-extension-pop-shell: init at 1.0.0
Date: Wed, 31 Mar 2021 20:14:55 +0000
Message-ID: <102150.rc605190735@nixpkgs.nixlore.dev>
In-Reply-To: <102150.patch.fcf0662807c9@nixpkgs.nixlore.dev>
References: <102150@nixpkgs.nixlore.dev> <102150.patch.fcf0662807c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102150#discussion_r605190735
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  makeFlags = [ "DESTDIR=$(out)" ];
> +  buildInputs = [ glib nodePackages.typescript ];
> +
> +  postInstall = ''
> +    mv $out/usr/* $out
> +    rmdir $out/usr

if you add  ` makeFlags = [ "XDG_DATA_HOME=$(out)/share" ];` you don't need to move the files
