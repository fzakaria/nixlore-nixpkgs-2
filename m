From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfabric: meta.platforms = lib.platforms.all and 1.13.0 -> 1.13.1
Date: Tue, 21 Sep 2021 13:46:07 +0000
Message-ID: <138780.rc713057343@nixpkgs.nixlore.dev>
In-Reply-To: <138780.patch.0ebf740d2d64@nixpkgs.nixlore.dev>
References: <138780@nixpkgs.nixlore.dev> <138780.patch.0ebf740d2d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138780#discussion_r713057343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfabric/default.nix b/pkgs/development/libraries/libfabric/default.nix
> @@ -1,29 +1,31 @@
> [...]
> +  nativeBuildInputs = [ pkg-config autoreconfHook ];
>  
> -  buildInputs = [ libpsm2 ] ;
> +  buildInputs = lib.optional enablePsm2 libpsm2;
>  
> -  configureFlags = [ "--enable-psm2=${libpsm2}" ] ;
> +  configureFlags =
> +    [ (if enablePsm2 then "--enable-psm2=${libpsm2}" else "--disable-psm2") ];

```suggestion
  configureFlags = [ (if enablePsm2 then "--enable-psm2=${libpsm2}" else "--disable-psm2") ];
```
