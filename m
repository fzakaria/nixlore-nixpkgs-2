From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 07:43:07 +0000
Message-ID: <256601.rc1334009741@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1334009741
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vpp/default.nix b/pkgs/servers/vpp/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +    ./0002-explicity-include-std-array.patch
> +  ];
> +
> +  sourceRoot = "vpp/src";
> +
> +  quicly = callPackage ./quicly { };
> +
> +  nativeBuildInputs = [ llvmPackages_14.clang cmake dpdk' intel-ipsec-mb' xdp-tools' libbpf libmnl elfutils zlib quicly rdma-core' python310 python310Packages.ply openssl libuuid subunit pkg-config libpcap jansson libnl libdaq srtp' mbedtls_2 check ];

Shouldn't `llvmPackages_14.clang` already be available, since `llvmPackages_14.stdenv` is used?
