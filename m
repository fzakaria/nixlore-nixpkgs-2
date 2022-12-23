From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libax25: init at 0.0.12-rc5
Date: Fri, 23 Dec 2022 07:37:27 +0000
Message-ID: <205376.rc1056108491@nixpkgs.nixlore.dev>
In-Reply-To: <205376.rc1056103039@nixpkgs.nixlore.dev>
References: <205376@nixpkgs.nixlore.dev> <205376.rc1056103039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205376#discussion_r1056108491
X-GitHub-Login: sarcasticadmin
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

Thanks @SuperSandro2000 , good catch
