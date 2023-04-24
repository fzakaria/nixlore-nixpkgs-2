From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: Add Darwin support
Date: Mon, 24 Apr 2023 21:39:41 +0000
Message-ID: <228027.rc1175806411@nixpkgs.nixlore.dev>
In-Reply-To: <228027.patch.b9ba5d3e7e09@nixpkgs.nixlore.dev>
References: <228027@nixpkgs.nixlore.dev> <228027.patch.b9ba5d3e7e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228027#discussion_r1175806411
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
> @@ -58,7 +59,7 @@ stdenv.mkDerivation rec {
>      patchShebangs compile-phazor.sh
>  
>      substituteInPlace extra/tauonmb.desktop --replace 'Exec=/opt/tauon-music-box/tauonmb.sh' 'Exec=${placeholder "out"}/bin/tauon'
> -  '';
> +  '' + (lib.optionalString stdenv.isDarwin "substituteInPlace compile-phazor.sh --replace 'gcc' 'clang'");

```suggestion
    substituteInPlace compile-phazor.sh --replace 'gcc' '${stdenv.cc.targetPrefix}cc'
  '';
```
