From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Wed, 25 May 2022 20:23:50 +0000
Message-ID: <153665.rc882085052@nixpkgs.nixlore.dev>
In-Reply-To: <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.patch.d675eefdb0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r882085052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -1,48 +1,55 @@
> [...]
>    hardeningDisable = [ "pic" "format" ];
>  
> -  # also maybe python2 to generate xorg.conf
> -  nativeBuildInputs = [ p7zip undmg ] ++ lib.optionals (!libsOnly) [ makeWrapper ] ++ kernel.moduleBuildDependencies;
> +  nativeBuildInputs = [ p7zip undmg perl autoPatchelfHook ]
> +    ++ lib.optionals (!libsOnly) [ makeWrapper ] ++ kernel.moduleBuildDependencies;
> +
> +  buildInputs = with xorg; [ stdenv.cc.cc libXrandr libXext libX11 libXcomposite libXinerama ]

```suggestion
  buildInputs = with xorg; [ libXrandr libXext libX11 libXcomposite libXinerama ]
```
We should have a compiler in the stdenv.
