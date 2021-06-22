From: "beezow" <beezow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emuflight-configurator: init at 0.3.5
Date: Tue, 22 Jun 2021 00:04:36 +0000
Message-ID: <127524.rc655784044@nixpkgs.nixlore.dev>
In-Reply-To: <127524.rc654981537@nixpkgs.nixlore.dev>
References: <127524@nixpkgs.nixlore.dev> <127524.rc654981537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127524#discussion_r655784044
X-GitHub-Login: beezow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/emuflight-configurator/default.nix b/pkgs/applications/science/robotics/emuflight-configurator/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin \
> +             $out/opt/${pname}
> +
> +    cp -r . $out/opt/${pname}/
> +    install -m 444 -D icon/emu_icon_128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
> +    cp -r ${desktopItem}/share/applications $out/share/

aah, I always get confused by buildInputs that do things rather than just provide a dependency
