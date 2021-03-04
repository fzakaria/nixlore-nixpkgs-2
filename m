From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Thu, 04 Mar 2021 02:36:43 +0000
Message-ID: <92782.rc587001376@nixpkgs.nixlore.dev>
In-Reply-To: <92782.patch.a2c7bd3c7c6a@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.patch.a2c7bd3c7c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r587001376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,38 @@
> [...]
> +  makeFlags = [
> +    "-Clib"
> +  ];
> +
> +  postInstall = ''
> +    ln $out/lib/libmosquitto_static.a $out/lib/libmosquitto.a
> +    ln $out/include/mosquitto.h $out/lib/mosquitto.h
> +  '';

Not sure if we want to add a meta section here.
