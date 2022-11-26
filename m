From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Sat, 26 Nov 2022 16:48:02 +0000
Message-ID: <200977.rc1032809563@nixpkgs.nixlore.dev>
In-Reply-To: <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1032809563
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  '';
> +
> +  preConfigure = ''
> +    sed -i "s@PREFIX = /usr/local@PREFIX = $out@g" config.mk
> +  '';
> +
> +  # Running make test requires an X11 server, so we skip it.
> +  doCheck = false;

you can probably run tests with xvfb-run
