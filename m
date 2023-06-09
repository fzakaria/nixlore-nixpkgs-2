From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Propagate DPDK build inputs
Date: Fri, 09 Jun 2023 16:18:21 +0000
Message-ID: <161053.rc1224505663@nixpkgs.nixlore.dev>
In-Reply-To: <161053.patch.8c5e3302a0a3@nixpkgs.nixlore.dev>
References: <161053@nixpkgs.nixlore.dev> <161053.patch.8c5e3302a0a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161053#discussion_r1224505663
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
> @@ -46,6 +41,10 @@ in stdenv.mkDerivation rec {
>      rdma-core
>      # Requested by pkg-config.
>      libbsd
> +    libbpf

Maybe you can propagate `libelf` and `zlib` here, and not in `libbpf`.
