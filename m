From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: init at 2.0.0-beta.3
Date: Wed, 01 Dec 2021 17:30:41 +0000
Message-ID: <148026.rc760414990@nixpkgs.nixlore.dev>
In-Reply-To: <148026.patch.2cd44864e37e@nixpkgs.nixlore.dev>
References: <148026@nixpkgs.nixlore.dev> <148026.patch.2cd44864e37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148026#discussion_r760414990
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/athens/default.nix b/pkgs/applications/misc/athens/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/athens.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/athens.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/athens.png \
> +      $out/share/icons/hicolor/512x512/apps/athens.png

```suggestion
    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/athens.png \
      -t $out/share/icons/hicolor/512x512/apps
```
