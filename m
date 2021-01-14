From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.clock-override: init at 12
Date: Thu, 14 Jan 2021 14:36:56 +0000
Message-ID: <109363.rc557440156@nixpkgs.nixlore.dev>
In-Reply-To: <109363.patch.dcfe06f55da7@nixpkgs.nixlore.dev>
References: <109363@nixpkgs.nixlore.dev> <109363.patch.dcfe06f55da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109363#discussion_r557440156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/clock-override/default.nix b/pkgs/desktops/gnome-3/extensions/clock-override/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  uuid = "clock-override@gnomeshell.kryogenix.org";
> +
> +  nativeBuildInputs = [ gettext glib unzip ];
> +
> +  unpackPhase = ''
> +    unzip $src

Please use fetchzip instead of fetchurl which removes this step.
