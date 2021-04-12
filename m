From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Mon, 12 Apr 2021 14:56:37 +0000
Message-ID: <119172.rc611704475@nixpkgs.nixlore.dev>
In-Reply-To: <119172.rc611244328@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.rc611244328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r611704475
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/trafficserver/default.nix b/pkgs/servers/http/trafficserver/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +    wrapProgram $out/bin/tspush \
> +      --set PERL5LIB '${with perlPackages; makePerlPath [ URI ]}' \
> +      --prefix PATH : "${lib.makeBinPath [ file ]}"
> +
> +    find "$out" -name '*.la' -delete
> +
> +    # ensure no files actually exist in this directory
> +    rmdir "$out/tmp-trafficserver"

Fixed.
