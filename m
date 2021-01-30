From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Sat, 30 Jan 2021 08:43:27 +0000
Message-ID: <109013.rc567218778@nixpkgs.nixlore.dev>
In-Reply-To: <109013.patch.5d5ed1a59cc4@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev> <109013.patch.5d5ed1a59cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#discussion_r567218778
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/isgx/default.nix b/pkgs/os-specific/linux/isgx/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -Dm644 isgx.ko -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/intel/sgx
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Intel SGX Linux Driver";
> +    homepage = "https://github.com/intel/linux-sgx-driver";
> +    license = with licenses; [ bsd3 gpl2 ];

I am inclined to say we no longer need this package because current linux testing adds an upstream sgx driver. Nevertheless you should mark this as broken for kernel newer or equal to 5.11.0.
