From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix cfs-zen-tweaks
Date: Mon, 29 May 2023 20:30:22 +0000
Message-ID: <223952.rc1209545400@nixpkgs.nixlore.dev>
In-Reply-To: <223952.patch.4017ae36a215@nixpkgs.nixlore.dev>
References: <223952@nixpkgs.nixlore.dev> <223952.patch.4017ae36a215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223952#discussion_r1209545400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cfs-zen-tweaks/default.nix b/pkgs/os-specific/linux/cfs-zen-tweaks/default.nix
> @@ -17,21 +17,16 @@ stdenv.mkDerivation rec {
> [...]
>        --replace '$(gawk' '$(${gawk}/bin/gawk'
>    '';
>  
> -  buildInputs = [
> -    gawk
> -  ];
> +  preFixup = ''
> +    chmod +x $out/lib/${pname}/set-${pname}.bash

```suggestion
    chmod +x $out/lib/cfs-zen-tweaks/set-cfs-zen-tweaks.bash
```
