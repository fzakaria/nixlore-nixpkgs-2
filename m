From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 07 Jul 2021 18:10:19 +0000
Message-ID: <129432.rc665601139@nixpkgs.nixlore.dev>
In-Reply-To: <129432.rc664617330@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.rc664617330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r665601139
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +      cp ${build}/gdb-sgx-plugin/sgx-gdb $out/bin/
> +
> +      # link sdk folder (several tools expect this exact folder structure)
> +      mkdir -p $out/sdk
> +      cp common/buildenv.mk $out/sdk/
> +
> +      ln -s $out/include $out/sdk/include
> +      ln -s $out/lib $out/sdk/lib

Yep, I've moved this to `/usr/share/sgxsdk` now so it's the same as the Debian package.
