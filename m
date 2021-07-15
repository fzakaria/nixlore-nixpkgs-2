From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] unbound: remove references to compile-time dependencies in outputs
Date: Thu, 15 Jul 2021 21:14:54 +0000
Message-ID: <125304.rc670810019@nixpkgs.nixlore.dev>
In-Reply-To: <125304.patch.6edbb14e811f@nixpkgs.nixlore.dev>
References: <125304@nixpkgs.nixlore.dev> <125304.patch.6edbb14e811f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125304#discussion_r670810019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -59,6 +59,13 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  # Remove references to compile-time dependencies that are included in the configure flags
> +  postConfigure = let
> +    inherit (builtins) storeDir;
> +  in ''
> +    sed -E '/CONFCMDLINE/ s;${storeDir}/[a-z0-9]{32}-;${storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-;g' -i config.h
> +  '';

```suggestion
  # Remove references to compile-time dependencies that are included in the configure flags
  postConfigure = ''
    sed -E '/CONFCMDLINE/ s|${builtins.storeDir}/[a-z0-9]{32}-|${builtins.storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g' -i config.h
  '';
```
