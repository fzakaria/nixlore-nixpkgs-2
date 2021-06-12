From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: init at unstable-2021-05-04
Date: Sat, 12 Jun 2021 03:07:06 +0000
Message-ID: <124135.rc650336766@nixpkgs.nixlore.dev>
In-Reply-To: <124135.patch.b72a4f44aee3@nixpkgs.nixlore.dev>
References: <124135@nixpkgs.nixlore.dev> <124135.patch.b72a4f44aee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124135#discussion_r650336766
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
> +  '';
> +
> +  meta = with lib; {
> +    description = "RealTek RTL8188eus WiFi driver with monitor mode & frame injection support";
> +    homepage = "https://github.com/aircrack-ng/rtl8188eus";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ fortuneteller2k ];

to narrow down failures
```suggestion
    maintainers = with maintainers; [ fortuneteller2k ];
    broken = kernel.isHarderned;
```
