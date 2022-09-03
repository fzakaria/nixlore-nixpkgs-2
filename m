From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-commander: init at 1.14.3
Date: Sat, 03 Sep 2022 14:41:14 +0000
Message-ID: <183362.rc962162717@nixpkgs.nixlore.dev>
In-Reply-To: <183362.patch.5bda48a78ee1@nixpkgs.nixlore.dev>
References: <183362@nixpkgs.nixlore.dev> <183362.patch.5bda48a78ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183362#discussion_r962162717
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/gnome-commander/default.nix b/pkgs/applications/file-managers/gnome-commander/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  postInstall = ''
> +    substituteInPlace "$out"/share/applications/org.gnome.${pname}.desktop \
> +      --replace Exec=${pname} Exec="$out"/bin/${pname}
> +
> +    mkdir -p -- "$out"/share/icons/hicolor/scalable/apps
> +    ln -s -- "$out"/share/pixmaps/${pname}.svg "$out"/share/icons/hicolor/scalable/apps/${pname}.svg
> +  '';
> +

Please enable parallel builds so it does not take aeons to build: https://github.com/NixOS/nixpkgs/pull/93234/files#diff-065ad42d6eda1a9fcca0e33141f7259afb7e4a2d138c588ed47f14d2aa155d68R59
