From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Thu, 19 Nov 2020 18:26:19 +0000
Message-ID: <92782.rc527105604@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc524323932@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc524323932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r527105604
X-GitHub-Login: leotaku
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

@rissson I don't fully understand what your change here is supposed to do. With this patch, the source and target path of the command are identical.
