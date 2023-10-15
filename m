From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapacitor: 1.5.7 -> 1.7.0
Date: Sun, 15 Oct 2023 19:38:31 +0000
Message-ID: <259152.rc1359934201@nixpkgs.nixlore.dev>
In-Reply-To: <259152.rc1350465880@nixpkgs.nixlore.dev>
References: <259152@nixpkgs.nixlore.dev> <259152.rc1350465880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259152#discussion_r1359934201
X-GitHub-Login: totoroot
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

Because `kapacitor` requires version 0.171.0 as a dependency. The same is done for packages `influxdb` defined in `pkgs/servers/nosql/influxdb/default.nix` and `influxdb2` defined in `pkgs/servers/nosql/influxdb2/default.nix`.

I could package the latest version of `flux`/`libflux`, but we still need version 0.171.0 for packaging `kapacitor`.
