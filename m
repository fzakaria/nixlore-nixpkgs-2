From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Fri, 20 Nov 2020 16:05:54 +0000
Message-ID: <92782.rc527793172@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc524323932@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc524323932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r527793172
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

Actually this was right, I probably was a bit too tired when I reviewed this, sorry.
