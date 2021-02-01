From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Mon, 01 Feb 2021 14:15:09 +0000
Message-ID: <109013.rc567855735@nixpkgs.nixlore.dev>
In-Reply-To: <109013.rc567218778@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev> <109013.rc567218778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#discussion_r567855735
X-GitHub-Login: oxalica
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

@Mic92 Broken predicate is added. BTW: Kernel 5.11 is not in master currently. I'll check it later.

@SuperSandro2000 It's gpl2Only. Fixed.
