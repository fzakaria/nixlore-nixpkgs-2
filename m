From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sun, 24 Jan 2021 15:19:43 +0000
Message-ID: <92782.rc563307459@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc547379151@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc547379151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r563307459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildPhase = ''
> +    cd lib
> +    make install
> +  '';
> +
> +  postInstall = ''
> +    cp $out/lib/libmosquitto_static.a $out/lib/libmosquitto.a

cp is useful when moving files from source to out but ln should be used when symlinking static libs in out or even mv.
