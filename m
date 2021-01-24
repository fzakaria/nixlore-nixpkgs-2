From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sun, 24 Jan 2021 15:18:47 +0000
Message-ID: <92782.rc563307338@nixpkgs.nixlore.dev>
In-Reply-To: <92782.patch.a2c7bd3c7c6a@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.patch.a2c7bd3c7c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r563307338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-DWITH_STATIC_LIBRARIES=YES"
> +    "-DWITH_DOCS=NO"
> +  ];
> +
> +  buildPhase = ''
> +    cd lib
> +    make install
> +  '';

Please use preBuild and makeFlags.
