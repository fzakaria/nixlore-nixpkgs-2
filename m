From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostinato: fix desktop file
Date: Fri, 27 May 2022 16:36:32 +0000
Message-ID: <174610.rc883773430@nixpkgs.nixlore.dev>
In-Reply-To: <174610.patch.dcd7915d177a@nixpkgs.nixlore.dev>
References: <174610@nixpkgs.nixlore.dev> <174610.patch.dcd7915d177a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174610#discussion_r883773430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ostinato/default.nix b/pkgs/applications/networking/ostinato/default.nix
> @@ -21,31 +22,34 @@ mkDerivation rec {
> [...]
> +  });
>  
> -  postInstall = ''
> -    mkdir -p $out/share/applications
> -    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +  preFixup = ''
> +    substituteInPlace $out/share/applications/ostinato.desktop \
> +      --subst-var out

```suggestion
```
