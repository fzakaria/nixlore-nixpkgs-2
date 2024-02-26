From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm_crb: probe of MSFT0101:00 failed with error 378
Date: Mon, 26 Feb 2024 05:49:09 +0000
Message-ID: <250166.c1963365897@nixpkgs.nixlore.dev>
In-Reply-To: <250166@nixpkgs.nixlore.dev>
References: <250166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250166#issuecomment-1963365897
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 很抱歉重新讨论这个问题，但我在 Raspberry Pi 4 上的 nixos 23.11 上遇到了非常类似的问题。在 内核6.1.21.2023.0405（nixos23.11 分支中 linux_rpi4 的当前版本）上找不到 该模块目前的解决方法是我使用以下代码来允许在重建内核时丢失内核模块：`tmp-crb`
> 
> ```
>   nixpkgs.overlays = [
>     (final: super: {
>       makeModulesClosure = x:
>         super.makeModulesClosure (x // { allowMissing = true; });
>     })
>   ];
> ```
> 
> 我不能 100% 确定这是一个 nixpkgs 问题，但目前我在 Raspberry Pi 4 上找不到任何关于此问题的参考。

I'm using `nixos-unstable` and https://github.com/NixOS/nixos-hardware/tree/master/raspberry-pi/4 , all seems good to me. Maybe it's something need to backport? I'm not sure if it's acceptable to discuss it here. If it's a rpi-4-only issue, maybe we should open a new issue and keep it quiet.
