From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Wed, 06 Jul 2022 17:30:50 +0000
Message-ID: <165188.rc915093851@nixpkgs.nixlore.dev>
In-Reply-To: <165188.rc915088041@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev> <165188.rc915088041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#discussion_r915093851
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -295,19 +362,22 @@ in
> [...]
> -      sinkGpuProviderName = if igpuDriver == "amdgpu" then
> +      gpuProviderName = if igpuDriver == "amdgpu" then
>          # find the name of the provider if amdgpu
>          "`${pkgs.xorg.xrandr}/bin/xrandr --listproviders | ${pkgs.gnugrep}/bin/grep -i AMD | ${pkgs.gnused}/bin/sed -n 's/^.*name://p'`"
>        else
>          igpuDriver;
> -    in optionalString syncCfg.enable ''
> +      providerCmdParams = if syncCfg.enable then "\"${gpuProviderName}\" NVIDIA-0" else "NVIDIA-G0 \"${gpuProviderName}\"";

It's intentional.  For some reason NVIDIA chose to do that.

https://us.download.nvidia.com/XFree86/Linux-x86_64/515.57/README/primerenderoffload.html

```
If GPU screen creation was successful, the log file /var/log/Xorg.0.log should contain lines with "NVIDIA(G0)", and querying the RandR providers with xrandr --listproviders should display a provider named "NVIDIA-G0" (for "NVIDIA GPU screen 0"). For example:
...
```
