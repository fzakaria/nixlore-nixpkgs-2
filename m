From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Sat, 30 Jan 2021 08:45:09 +0000
Message-ID: <109013.rc567218926@nixpkgs.nixlore.dev>
In-Reply-To: <109013.rc567218778@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev> <109013.rc567218778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#discussion_r567218926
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

Btw this is what you need to enable to have it in the kernel: https://github.com/Mic92/doctor-cluster-config/commit/bb70ed032ec876b93e2c4263af3542aa56fd7bdd#diff-d33b7b1f936a6f8f74abe312c8ef8737c4b53a525878f08564a4d0c163f2be5cR15
