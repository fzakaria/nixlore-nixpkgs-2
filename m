From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Mon, 16 Nov 2020 14:50:15 +0000
Message-ID: <92782.rc524323932@nixpkgs.nixlore.dev>
In-Reply-To: <92782.patch.a2c7bd3c7c6a@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.patch.a2c7bd3c7c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r524323932
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildPhase = ''
> +    cd lib
> +    make install
> +  '';
> +
> +  postInstall = ''
> +    cp $out/lib/libmosquitto_static.a $out/lib/libmosquitto.a
> +    cp $out/include/mosquitto.h $out/lib/mosquitto.h

```suggestion
    cp $out/include/mosquitto.h $out/include/mosquitto.h
```
Netdata will look for those files in the wrong place, but that should be fixed in the `preConfigure` hook of the netdata package, not here.
