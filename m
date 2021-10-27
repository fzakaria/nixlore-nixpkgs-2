From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clpm: 0.3.6 -> 0.4.1
Date: Wed, 27 Oct 2021 19:39:04 +0000
Message-ID: <143163.rc737787917@nixpkgs.nixlore.dev>
In-Reply-To: <143163.patch.6342c815e3e1@nixpkgs.nixlore.dev>
References: <143163@nixpkgs.nixlore.dev> <143163.patch.6342c815e3e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143163#discussion_r737787917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -2,40 +2,54 @@
> [...]
>    '';
>  
>    installPhase = ''
>      runHook preInstall
>  
> -    INSTALL_ROOT=$out sh install.sh
> +    cd build/release-staging/dynamic/clpm-${version}*/
> +    INSTALL_ROOT=$out/ sh install.sh

```suggestion
    INSTALL_ROOT=$out/ bash install.sh
```
