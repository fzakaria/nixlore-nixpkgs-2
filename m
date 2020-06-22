From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Mon, 22 Jun 2020 23:28:07 +0000
Message-ID: <90706.rc443878572@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc441975661@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc441975661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r443878572
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  patches = [
> +    ./prometheus-client-c-0.1.1.patch
> +  ];
> +
> +  preConfigure = ''
> +    cd prom
> +    export TEST=0

This was fixed already upstream... I don't love this fetchpatch thing but well, operating under the assumption they'll release a new version soon and we'll be able to get rid of those patches.
