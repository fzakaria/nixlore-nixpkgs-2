From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnping: init at 2021-04-04
Date: Mon, 15 Nov 2021 10:22:53 +0000
Message-ID: <135026.rc749185860@nixpkgs.nixlore.dev>
In-Reply-To: <135026.patch.fd5a074a9b69@nixpkgs.nixlore.dev>
References: <135026@nixpkgs.nixlore.dev> <135026.patch.fd5a074a9b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135026#discussion_r749185860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cnping/default.nix b/pkgs/tools/networking/cnping/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ libglvnd xorg.libXinerama xorg.libXext xorg.libX11 ];
> +
> +  # The "linuxinstall" target won't work for us:
> +  # it tries to setcap and copy to a FHS directory
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/man/man1}
> +    cp cnping $out/bin/cnping
> +    cp cnping.1 $out/share/man/man1/cnping.1

This should use installManPage.
