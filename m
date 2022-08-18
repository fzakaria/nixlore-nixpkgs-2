From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: unstable-2021-05-04 -> unstable-2022-03-19
Date: Thu, 18 Aug 2022 21:20:54 +0000
Message-ID: <187322.rc949612212@nixpkgs.nixlore.dev>
In-Reply-To: <187322.patch.0e790351a047@nixpkgs.nixlore.dev>
References: <187322@nixpkgs.nixlore.dev> <187322.patch.0e790351a047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187322#discussion_r949612212
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
> @@ -25,17 +25,23 @@ stdenv.mkDerivation {
> [...]
> -
>    meta = with lib; {
>      description = "RealTek RTL8188eus WiFi driver with monitor mode & frame injection support";
>      homepage = "https://github.com/aircrack-ng/rtl8188eus";
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ fortuneteller2k ];
> -    broken = kernel.kernelAtLeast "5.15" || kernel.isHardened;
> +    broken = (lib.versionAtLeast kernel.version "5.17") || (kernel.version == "5.4" && kernel.isHardened);

```suggestion
    broken = (lib.versionAtLeast kernel.version "5.17") || ((lib.versions.majorMinor kernel.version) == "5.4" && kernel.isHardened);
```
