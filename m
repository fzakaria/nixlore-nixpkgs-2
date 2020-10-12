From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 02:46:46 +0000
Message-ID: <100120.rc503011770@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc502991456@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc502991456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r503011770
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

> I also install to /etc/polkit-1 but through the nixos module. Was also wondering about an option to control if these rules are installed/enabled or not.

What i meant was this is how polkit loads these rules:
![Screenshot from 2020-10-11 22-42-49](https://user-images.githubusercontent.com/28888242/95699800-76aea100-0c13-11eb-87b9-20b54d0db40a.png)


polkit is configured with `"--datadir=${system}/share"`, ${system} being `/run/current-system/sw`.
So I think it should be able to load these rules by virtue of it being in systemPackages, no?
And it also seem you have the path incorrect as `share/polkit-1/rules` when it should be `share/polkit-1/rules.d`.
