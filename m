From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Tue, 30 Jun 2020 17:26:45 +0000
Message-ID: <91738.rc447856897@nixpkgs.nixlore.dev>
In-Reply-To: <91738.rc447728139@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.rc447728139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r447856897
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +	  exec = "gtkcord3";
> +	  icon = "gtkcord3";
> +	  categories = "GTK;GNOME;Chat;";
> +  };
> +
> +	preFixup = ''
> +    # Create directory
> +    install -d $out/share/applications/

the `-d` option only exists to create directories. Not create and write. From the man page `install [OPTION]... -d DIRECTORY...`. Doing `install -d "${desktopFile}"/share/applications/* $out/share/applications/` does not work
