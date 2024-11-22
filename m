From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8188fu: init at 2022-06-11
Date: Fri, 22 Nov 2024 09:22:55 +0000
Message-ID: <186733.rc1853588916@nixpkgs.nixlore.dev>
In-Reply-To: <186733.patch.71b0a4b2d720@nixpkgs.nixlore.dev>
References: <186733@nixpkgs.nixlore.dev> <186733.patch.71b0a4b2d720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186733#discussion_r1853588916
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188fu/default.nix b/pkgs/os-specific/linux/rtl8188fu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "Driver for Realtek rtl8188fu";
> +    homepage = "https://github.com/kelebek333/rtl8188fu";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ puffnfresh ];

```suggestion
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ puffnfresh ];
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryFirmware
    ];
```
