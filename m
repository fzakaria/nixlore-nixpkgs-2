From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav-configurator: init at 3.0.2
Date: Tue, 30 Nov 2021 00:06:05 +0000
Message-ID: <147367.rc758829804@nixpkgs.nixlore.dev>
In-Reply-To: <147367.rc756965973@nixpkgs.nixlore.dev>
References: <147367@nixpkgs.nixlore.dev> <147367.rc756965973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147367#discussion_r758829804
X-GitHub-Login: wucke13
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

I can confirm this behavior, the desktop item does not appear in `$out` with the current expression. I think this might be cause by the way the phases are defined.
Add the following to the `installPhase`:

```
runHook preInstall

...

runHook postInstall
```

Maybe then the `copyDesktopItems` works?
