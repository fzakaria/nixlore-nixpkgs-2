From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Thu, 04 Mar 2021 10:09:39 +0000
Message-ID: <114436.rc587333122@nixpkgs.nixlore.dev>
In-Reply-To: <114436.rc583781079@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev> <114436.rc583781079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#discussion_r587333122
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [ gnome-icon-theme hicolor-icon-theme ];
> +
> +  dontDropIconThemeCache = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons/${pname}
> +    cp -r * $out/share/icons/${pname}/
> +    gtk-update-icon-cache $out/share/icons/${pname} || true

I tried both suggestions in that thread and nothing worked, unfortunately. I left a question in the [official site](https://www.gnome-look.org/p/1425426/) but I doubt I'll get a response anytime soon.

FWIW I'm using this icon theme on my machine. If anyone out there wants to give it a try now, you can have a look here (using Home Manager): https://github.com/gvolpe/nix-config/blob/master/home/themes/default.nix
