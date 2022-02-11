From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: re-init at 0.8.2
Date: Fri, 11 Feb 2022 00:06:30 +0000
Message-ID: <159057.rc804254669@nixpkgs.nixlore.dev>
In-Reply-To: <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
References: <159057@nixpkgs.nixlore.dev> <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159057#discussion_r804254669
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -1,31 +1,113 @@
> [...]
> +    ${udev_rules}
> +    EOF
> 
> -  extraInstallCommands = ''
> -    mv $out/bin/${name} $out/bin/qFlipper
> -    install -m 444 -D ${appimageContents}/qFlipper.desktop -t $out/share/applications
> -    cp -r ${appimageContents}/usr/share/icons $out/share
>    '';

```suggestion
    runHook postInstall
  ``;
```
