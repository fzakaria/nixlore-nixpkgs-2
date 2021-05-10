From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Mon, 10 May 2021 23:09:25 +0000
Message-ID: <122472.rc629739111@nixpkgs.nixlore.dev>
In-Reply-To: <122472.patch.29c577c21835@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev> <122472.patch.29c577c21835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#discussion_r629739111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -40,7 +40,7 @@ in stdenv.mkDerivation rec {
>    ] ++ lib.optional guiSupport makeWrapper;
>  
>    buildInputs = [ boehmgc readline ]
> -  ++ lib.optional guiSupport tk
> +  ++ lib.optionals guiSupport [tk tcl.tclPackageHook tcllib]

```suggestion
  ++ lib.optionals guiSupport [ tk tcl.tclPackageHook tcllib ]
```
