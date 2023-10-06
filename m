From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpdk: fixup shared compilation
Date: Fri, 06 Oct 2023 09:20:41 +0000
Message-ID: <259244.rc1348467383@nixpkgs.nixlore.dev>
In-Reply-To: <259244.patch.78f8d9783f22@nixpkgs.nixlore.dev>
References: <259244@nixpkgs.nixlore.dev> <259244.patch.78f8d9783f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259244#discussion_r1348467383
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
> @@ -68,7 +68,7 @@ in stdenv.mkDerivation rec {
>    ]
>    # kni kernel driver is currently not compatble with 5.11
>    ++ lib.optional (mod && kernel.kernelOlder "5.11") "-Ddisable_drivers=kni"
> -  ++ lib.optional (!shared) "-Ddefault_library=static"
> +  ++ [(if shared then "-Ddefault_library=shared" else "-Ddefault_library=static")]

I wonder if we should stick to shared by default?
