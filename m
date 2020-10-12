From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 02:28:09 +0000
Message-ID: <100120.rc503007952@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc502991456@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc502991456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r503007952
X-GitHub-Login: unode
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

About installing to `\etc` I was referring to https://github.com/NixOS/nixpkgs/blob/2ff45e726e1871aaf84039efb0d6acb89eaa7be1/nixos/modules/services/desktops/cpupower-gui.nix#L23 in the nixos module
