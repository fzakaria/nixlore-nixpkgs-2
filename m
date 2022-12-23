From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libax25: init at 0.0.12-rc5
Date: Fri, 23 Dec 2022 07:30:24 +0000
Message-ID: <205376.rc1056103039@nixpkgs.nixlore.dev>
In-Reply-To: <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
References: <205376@nixpkgs.nixlore.dev> <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205376#discussion_r1056103039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libax25/default.nix b/pkgs/development/libraries/libax25/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchurl {
> +    url = "https://linux-ax25.in-berlin.de/pub/ax25-lib/libax25-${version}.tar.gz";
> +    hash = "sha256-vxV5GVDOHr38N/512ArZpnZ+a7FTbXBNpoSJkc9DI98=";
> +  };
> +
> +  configureFlags = [ "--sysconfdir=/etc" ];
> +
> +  LDFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-static-libgcc -static";

```suggestion
  LDFLAGS = lib.optionals stdenv.hostPlatform.isStatic [ "-static-libgcc" "-static" ];
```
