From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix cfs-zen-tweaks
Date: Mon, 29 May 2023 20:30:14 +0000
Message-ID: <223952.rc1209545316@nixpkgs.nixlore.dev>
In-Reply-To: <223952.patch.4017ae36a215@nixpkgs.nixlore.dev>
References: <223952@nixpkgs.nixlore.dev> <223952.patch.4017ae36a215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223952#discussion_r1209545316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cfs-zen-tweaks/default.nix b/pkgs/os-specific/linux/cfs-zen-tweaks/default.nix
> @@ -17,21 +17,16 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  postPatch = ''
> -    patchShebangs set-cfs-zen-tweaks.bash
> -    chmod +x set-cfs-zen-tweaks.bash
> -    substituteInPlace set-cfs-zen-tweaks.bash \
> +  preConfigure = ''
> +    substituteInPlace set-${pname}.bash \

```suggestion
    substituteInPlace set-cfs-zen-tweaks.bash \
```
substituting pname wherever possible just makes the code harder to read
