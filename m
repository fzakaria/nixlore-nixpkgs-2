From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapacitor: 1.5.7 -> 1.7.0
Date: Sun, 15 Oct 2023 20:25:32 +0000
Message-ID: <259152.rc1359944713@nixpkgs.nixlore.dev>
In-Reply-To: <259152.rc1350465880@nixpkgs.nixlore.dev>
References: <259152@nixpkgs.nixlore.dev> <259152.rc1350465880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259152#discussion_r1359944713
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/kapacitor/default.nix b/pkgs/servers/monitoring/kapacitor/default.nix
> @@ -1,23 +1,94 @@
> [...]
> +      mkdir -p $out/include $out/pkgconfig
> +      cp -r $NIX_BUILD_TOP/source/libflux/include/influxdata $out/include
> +      substitute $pkgcfgPath $out/pkgconfig/flux.pc \
> +        --replace /out $out
> +    '' + lib.optionalString stdenv.isDarwin ''
> +      install_name_tool -id $out/lib/libflux.dylib $out/lib/libflux.dylib
> +    '';
> +  };

I think packaging flux as a separate package and then doing `overrideAttrs` to change the version used by kapacitor would be the preferred way to go.
