From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Tue, 08 Mar 2022 16:03:25 +0000
Message-ID: <162535.rc821816857@nixpkgs.nixlore.dev>
In-Reply-To: <162535.patch.70c1e849c0b5@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.patch.70c1e849c0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r821816857
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/pacemaker/default.nix b/pkgs/misc/logging/pacemaker/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [
> +    "-Wno-error=strict-prototypes"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  postInstall = ''
> +    mv $out$out/* $out

I'm not sure what happens here. Is that a weird directory structure through the build system?
