From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plexamp: add darwin pkgs
Date: Wed, 09 Aug 2023 12:52:38 +0000
Message-ID: <248091.rc1288435843@nixpkgs.nixlore.dev>
In-Reply-To: <248091.patch.378ade7f8559@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev> <248091.patch.378ade7f8559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091#discussion_r1288435843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/linux.nix b/pkgs/applications/audio/plexamp/linux.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    ln -s $out/bin/${pname}-${version} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
> +    install -m 444 -D ${appimageContents}/plexamp.png \
> +      $out/share/icons/hicolor/512x512/apps/plexamp.png
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

Please do not substitute pname everywhere, it is unnecessary and increases complexity
