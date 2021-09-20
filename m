From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cozy-drive: Add Cozy Drive package.
Date: Mon, 20 Sep 2021 23:04:22 +0000
Message-ID: <138730.rc712572289@nixpkgs.nixlore.dev>
In-Reply-To: <138730.patch.f250d7808294@nixpkgs.nixlore.dev>
References: <138730@nixpkgs.nixlore.dev> <138730.patch.f250d7808294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138730#discussion_r712572289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cozy-drive/default.nix b/pkgs/applications/networking/cozy-drive/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +appimageTools.wrapType2 {
> +  inherit name src;
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +    cp -r ${appimageContents}/usr/share/icons $out/share

I wouldn't mind if we used less pname here.
