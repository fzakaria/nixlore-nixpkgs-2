From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] linuxPackages.*: various fixes related to cross compilation
Date: Sun, 06 Mar 2022 15:30:11 +0000
Message-ID: <159925.rc820249771@nixpkgs.nixlore.dev>
In-Reply-To: <159925.patch.cdfe6962e971@nixpkgs.nixlore.dev>
References: <159925@nixpkgs.nixlore.dev> <159925.patch.cdfe6962e971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159925#discussion_r820249771
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/can-isotp/default.nix b/pkgs/os-specific/linux/can-isotp/default.nix
> @@ -12,16 +12,17 @@ stdenv.mkDerivation {
> [...]
> +  ];
>  
>    buildPhase = ''
> -    make modules
> +    make modules $makeFlags
>    '';
>  
>    installPhase = ''

```suggestion
  installTargets = [ "modules_install" ];
```
