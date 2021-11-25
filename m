From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav-configurator: init at 3.0.2
Date: Thu, 25 Nov 2021 15:20:43 +0000
Message-ID: <147367.rc756978218@nixpkgs.nixlore.dev>
In-Reply-To: <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
References: <147367@nixpkgs.nixlore.dev> <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147367#discussion_r756978218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +             $out/opt/${pname}
> +
> +    cp -r ${pname} inav-configurator $out/opt/${pname}/
> +    install -m 444 -D $icon $out/share/icons/hicolor/128x128/apps/${pname}.png
> +    cp -r ${desktopItem}/share/applications $out/share/
> +
> +    chmod +x $out/opt/${pname}/${pname}
> +    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/${pname}/${pname}

Please don't substitute pname everywhere as it makes the code hard to understand.
