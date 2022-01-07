From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Fri, 07 Jan 2022 08:42:28 +0000
Message-ID: <98942.c1007232584@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-1007232584
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New findings:
> 
>     * so for prime to work we need to have `/dev/nvidia0`, which means, we need to have the nvidia card being detected before the intel one in `/dev/sys/drm`
> 
>     * when `hardware.nvidia.powerManagement.enable=false`
>       
>       * I get card0 => nvidia and card1 => intel
> 
>     * when `hardware.nvidia.powerManagement.enable=true`
>       
>       * I get card0 => intel and card1 => nvidia
> 
> 
> It feels cursed but that's what I found!

`powerManagement` didn't seem to affect the order for me. Do we know how DRM decides what order to do?
