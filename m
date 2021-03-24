From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Wed, 24 Mar 2021 12:28:41 +0000
Message-ID: <92782.rc600431323@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc587001376@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc587001376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r600431323
X-GitHub-Login: rissson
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

I mean, this package will likely disappear in a few weeks, plus it's only used by netdata.
