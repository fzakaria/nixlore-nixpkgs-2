From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DPDK improvements
Date: Fri, 28 Jan 2022 08:44:37 +0000
Message-ID: <156790.rc794302468@nixpkgs.nixlore.dev>
In-Reply-To: <156790.rc793234499@nixpkgs.nixlore.dev>
References: <156790@nixpkgs.nixlore.dev> <156790.rc793234499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156790#discussion_r794302468
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
> @@ -59,30 +65,28 @@ in stdenv.mkDerivation rec {
>    ++ lib.optional (!shared) "-Ddefault_library=static"
>    ++ lib.optional stdenv.isx86_64 "-Dmachine=nehalem"
>    ++ lib.optional stdenv.isAarch64 "-Dmachine=generic"
> -  ++ lib.optional mod "-Dkernel_dir=${placeholder "kmod"}/lib/modules/${kernel.modDirVersion}"
> +  ++ lib.optionals mod [
> +    "-Dkernel_dir=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "-Dkernel_install_dir=${placeholder "kmod"}/lib/modules/${kernel.modDirVersion}"

Indeed, strange that I didn't have these issues when building. Fixed.
