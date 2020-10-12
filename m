From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 00:56:01 +0000
Message-ID: <100120.rc502991456@nixpkgs.nixlore.dev>
In-Reply-To: <100120.r506237437@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.r506237437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r502991456
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,69 @@
> [...]
> +    patchShebangs ./build-aux/meson/postinstall.py
> +  '';
> +
> +  # Polkit rules aren't installed and we need them to authorize users via polkit
> +  # we refer to this file in the corresponding nixos module
> +  postInstall = ''
> +    mkdir ${placeholder "out"}/share/polkit-1/rules/
> +    cp ../data/polkit/cpupower-gui.rules ${placeholder "out"}/share/polkit-1/rules

can you install these to `etc/polkit-1/rules.d/cpupower-gui.rules`? and also purge `.pkla` from the output? It appears to read them from multiple locations https://www.freedesktop.org/software/polkit/docs/latest/polkit.8.html, and I think the supported one on NixOS (IIRC) is at `etc/`. For consistency we should install it there as well
