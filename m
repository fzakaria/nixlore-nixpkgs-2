From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Propagate DPDK build inputs
Date: Fri, 09 Jun 2023 16:17:15 +0000
Message-ID: <161053.rc1224504771@nixpkgs.nixlore.dev>
In-Reply-To: <161053.patch.ef89fad07f96@nixpkgs.nixlore.dev>
References: <161053@nixpkgs.nixlore.dev> <161053.patch.ef89fad07f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161053#discussion_r1224504771
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
> @@ -22,7 +22,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ libelf zlib ];
> +  # Requested by pkg-config.
> +  propagatedBuildInputs = [ libelf zlib ];

Also, I'm pretty sure this adds too much closure to all dependents of `libbpf`, like systemd for instance.
