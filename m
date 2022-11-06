From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Sun, 06 Nov 2022 10:14:48 +0000
Message-ID: <199294.rc1014802708@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1014726372@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1014726372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1014802708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/{applications,pixmaps}
> +    cp ${appimageContents}/net.davidotek.pupgui2.desktop $out/share/applications/${pname}.desktop
> +    cp ${appimageContents}/net.davidotek.pupgui2.png $out/share/pixmaps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=net.davidotek.pupgui2' 'Exec=${name}' \
> +      --replace 'Icon=net.davidotek.pupgui2' 'Icon=${pname}'

I just tried to guess what the correct values would be. If they are wrong then please use the correct ones.

I am not a big fan of substituting pname where possible but if they name of the file depends on pname then feel free to use it.
