From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 03 Aug 2021 23:16:10 +0000
Message-ID: <129432.rc682162141@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r682162141
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,296 @@
> [...]
> +      cp ${build}/libsgx_urts.so $out/lib64/
> +      cp ${build}/libsgx_enclave_common.so $out/lib64/libsgx_enclave_common.so.1
> +
> +      # install provided udev rules
> +      mkdir -p $out/etc/udev/rules.d
> +      cp linux/installer/common/libsgx-enclave-common/91-sgx-enclave.rules $out/etc/udev/rules.d/
> +      cp linux/installer/common/sgx-aesm-service/92-sgx-provision.rules $out/etc/udev/rules.d/
> +    '';

I like the idea to compile and run some of the SDK samples in simulation mode in the `installCheckPhase`. That way we can have some confidence the SDK is working.

https://github.com/yaxitech/nix-linux-sgx/blob/7aea4d11910d011b37a3f5bc1daa9307a86b15c2/pkgs/intel-sgx/sdk.nix#L205-L241
