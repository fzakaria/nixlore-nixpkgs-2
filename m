From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Thu, 15 Dec 2022 00:21:03 +0000
Message-ID: <200977.rc1049095723@nixpkgs.nixlore.dev>
In-Reply-To: <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.patch.84edcb0b64af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1049095723
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  postPatch = ''
> +    cp ${./Cargo.lock} src/Cargo.lock
> +  '';
> +
> +  cargoRoot = "src";
> +
> +  preConfigure = ''

Some more corners to trim

1. this should be a postPatch
2. It is better to remove this setting from config.mk: `sed -i "s@PREFIX = /usr/local@@g" config.mk`
3. Way better: remove this preConfigure completely, and use `installFlags = [ "PREFIX=$(out)" ];` instead.
