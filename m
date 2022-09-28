From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zecwallet-lite: 1.7.13 -> 1.8.8
Date: Wed, 28 Sep 2022 20:20:19 +0000
Message-ID: <193276.rc982826413@nixpkgs.nixlore.dev>
In-Reply-To: <193276.patch.98804884afd3@nixpkgs.nixlore.dev>
References: <193276@nixpkgs.nixlore.dev> <193276.patch.98804884afd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193276#discussion_r982826413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zecwallet-lite/default.nix b/pkgs/applications/blockchains/zecwallet-lite/default.nix
> @@ -16,7 +16,7 @@ appimageTools.wrapType2 rec {
>  
>        install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
>        substituteInPlace $out/share/applications/${pname}.desktop \
> -        --replace 'Exec=AppRun' 'Exec=${pname}'
> +        --replace 'Exec=AppRun' "Exec=$out/bin/${pname}"

```suggestion
        --replace 'Exec=AppRun' "Exec=$out/bin/zecwallet-lite"
```
