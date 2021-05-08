From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8812au: 5.6.4.2 -> 5.9.3.2
Date: Sat, 08 May 2021 17:04:41 +0000
Message-ID: <122188.rc628773080@nixpkgs.nixlore.dev>
In-Reply-To: <122188.patch.e55deb977665@nixpkgs.nixlore.dev>
References: <122188@nixpkgs.nixlore.dev> <122188.patch.e55deb977665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122188#discussion_r628773080
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
> @@ -42,8 +42,8 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "Driver for Realtek 802.11ac, rtl8812au, provides the 8812au mod";
> -    homepage = "https://github.com/gordboy/rtl8812au-5.6.4.2";
> -    license = licenses.gpl2;
> +    homepage = "https://github.com/gordboy/rtl8812au-5.9.3.2";
> +    license = licenses.gpl2Only;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ danielfullmer ];

```suggestion
    maintainers = with maintainers; [ danielfullmer ];
    broken = kernel.kernelOlder "4.10" || kernel.isHardened;
```

to remove unsupported kernels.
