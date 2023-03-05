From: "samnystrom" <samnystrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] someblocks: init at 1.0.1
Date: Sun, 05 Mar 2023 03:08:15 +0000
Message-ID: <219543.rc1125589673@nixpkgs.nixlore.dev>
In-Reply-To: <219543.rc1125568196@nixpkgs.nixlore.dev>
References: <219543@nixpkgs.nixlore.dev> <219543.rc1125568196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219543#discussion_r1125589673
X-GitHub-Login: samnystrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/someblocks/default.nix b/pkgs/applications/misc/someblocks/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  NIX_CFLAGS_COMPILE = [ "-Wno-unused-result" ];
> +
> +  installPhase = ''
> +    make install PREFIX="$out"
> +  '';

I tried that first, but it didn’t work - make just tried to create /usr/local.
