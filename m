From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 07 Jul 2021 18:01:20 +0000
Message-ID: <129432.rc665595325@nixpkgs.nixlore.dev>
In-Reply-To: <129432.rc664616676@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.rc664616676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r665595325
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +      cp ${build}/libsgx_launch_deploy.so $out/lib/libsgx_launch.so
> +      cp ${build}/libsgx_launch_sim.so $out/lib/
> +      cp ${build}/libsgx_quote_ex_deploy.so $out/lib/libsgx_quote_ex.so
> +      cp ${build}/libsgx_quote_ex_sim.so $out/lib/
> +      cp ${build}/libsgx_uae_service_deploy.so $out/lib/libsgx_uae_service.so
> +      cp ${build}/libsgx_uae_service_sim.so $out/lib/
> +      cp ${build}/libsgx_urts_deploy.so $out/lib/libsgx_urts.so
> +      cp ${build}/libsgx_urts_sim.so $out/lib/libsgx_urts_sim.so

No - because some of the libraries have different names in the output directory, so we can't do a blanket copy on them all.
