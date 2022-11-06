From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Sun, 06 Nov 2022 00:06:26 +0000
Message-ID: <199294.rc1014744942@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1014726372@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1014726372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1014744942
X-GitHub-Login: michaelBelsanti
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

It is set to `Exec=${name}` as `name` is the name given to the resulting binary.

Is there a reason to use `Icon=protonup-qt-bin` instead of `Icon=${pname}` when the icon will always be named using `pname`?
