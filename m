From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: wrap with pciutils
Date: Fri, 16 Apr 2021 15:34:07 +0000
Message-ID: <119621.rc614931703@nixpkgs.nixlore.dev>
In-Reply-To: <119621.patch.4130abfe1295@nixpkgs.nixlore.dev>
References: <119621@nixpkgs.nixlore.dev> <119621.patch.4130abfe1295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119621#discussion_r614931703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
> @@ -13,10 +13,16 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
>    postPatch = ''
>      patchShebangs --host neofetch
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/neofetch \
> +      --prefix PATH : ${pciutils}/bin

```suggestion
      --prefix PATH : ${lib.makeBinPath [ pciutils ]}
```
