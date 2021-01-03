From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttygif: add missing dependencies on xwd, imagemagick
Date: Sun, 03 Jan 2021 09:14:13 +0000
Message-ID: <108260.rc550978893@nixpkgs.nixlore.dev>
In-Reply-To: <108260.patch.0d758e68a236@nixpkgs.nixlore.dev>
References: <108260@nixpkgs.nixlore.dev> <108260.patch.0d758e68a236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108260#discussion_r550978893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttygif/default.nix b/pkgs/tools/misc/ttygif/default.nix
> @@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "CC:=$(CC)" "PREFIX=${placeholder "out"}" ];
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +  postInstall = ''
> +    wrapProgram $out/bin/ttygif \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ imagemagick xwd ]}

```suggestion
      --prefix PATH : ${stdenv.lib.makeBinPath [ imagemagick xorg.xwd ]}
```
