From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav-configurator: init at 3.0.2
Date: Thu, 25 Nov 2021 15:04:12 +0000
Message-ID: <147367.rc756965973@nixpkgs.nixlore.dev>
In-Reply-To: <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
References: <147367@nixpkgs.nixlore.dev> <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147367#discussion_r756965973
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin \
> +             $out/opt/${pname}
> +
> +    cp -r ${pname} inav-configurator $out/opt/${pname}/
> +    install -m 444 -D $icon $out/share/icons/hicolor/128x128/apps/${pname}.png
> +    cp -r ${desktopItem}/share/applications $out/share/

```suggestion
```
We don't need to copy manually if you make the desktopItem a real attribute and then add copyDesktopItems to nativeBuildInputs.

See here for an example: https://github.com/fufexan/nixpkgs/blob/71d0e49b24ce41dffe5b6d492cb122ccd084536f/pkgs/applications/audio/helvum/default.nix#L33
