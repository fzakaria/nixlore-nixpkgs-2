From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crypto-org-wallet: init at version 0.1.1
Date: Thu, 25 Mar 2021 02:10:15 +0000
Message-ID: <117497.rc600992742@nixpkgs.nixlore.dev>
In-Reply-To: <117497.patch.e59ca2a6bbd6@nixpkgs.nixlore.dev>
References: <117497@nixpkgs.nixlore.dev> <117497.patch.e59ca2a6bbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117497#discussion_r600992742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/crypto-org-wallet.nix b/pkgs/applications/blockchains/crypto-org-wallet.nix
> @@ -0,0 +1,34 @@
> [...]
> +  appimageContents = appimageTools.extractType2 { inherit name src; };
> +in appimageTools.wrapType2 rec {
> +  inherit name src;
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
> +    ${imagemagick}/bin/convert ${appimageContents}/${pname}.png -resize 512x512 ${pname}_512.png

```suggestion
    convert ${appimageContents}/${pname}.png -resize 512x512 ${pname}_512.png
```
