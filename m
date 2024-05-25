From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Sat, 25 May 2024 17:57:39 +0000
Message-ID: <243137.rc1614791745@nixpkgs.nixlore.dev>
In-Reply-To: <243137@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1614791745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopenblt/default.nix b/pkgs/development/libraries/libopenblt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-cWdc6Imd6IBqYQRNEafp3bDDQLgdpE90fxSkY+vzhAM=";
> +  };
> +
> +  preConfigure = "cd ./Host/Source/LibOpenBLT/";
> +
> +  installPhase = ''
> +    install -D $NIX_BUILD_TOP/source/Host/libopenblt.so $out/lib/libopenblt.so
> +    install -D $NIX_BUILD_TOP/source/Host/Source/LibOpenBLT/openblt.h $out/include/openblt.h

We can rely on pwd here

```suggestion
    install -D Host/libopenblt.so $out/lib/libopenblt.so
    install -D Host/Source/LibOpenBLT/openblt.h $out/include/openblt.h
```
