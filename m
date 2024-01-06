From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use HIP/ROCM with Blender on a 5600G
Date: Sat, 06 Jan 2024 23:35:34 +0000
Message-ID: <200467.c1879876725@nixpkgs.nixlore.dev>
In-Reply-To: <200467@nixpkgs.nixlore.dev>
References: <200467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200467#issuecomment-1879876725
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added everything to my configs, despite this I still have no support with `blender-hip` with my RX 6800
> 
> amd-gpu.nix
> 
> ```
> {
>   config,
>   pkgs,
>   ...
> }: {
>   # TODO: Figure out how to add pro drivers as well
>   boot.initrd.kernelModules = ["amdgpu"];
>   services.xserver.videoDrivers = ["amdgpu"];
> 
>   hardware.opengl.extraPackages = with pkgs; [
>     rocmPackages.clr.icd
>     rocm-opencl-icd
>     rocm-opencl-runtime
>     amdvlk
>   ];
> 
>   hardware.opengl.extraPackages32 = with pkgs; [
>     driversi686Linux.amdvlk
>   ];
> 
>   systemd.tmpfiles.rules = [
>     "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}"
>   ];
> 
>   hardware.opengl.driSupport = true;
>   hardware.opengl.driSupport32Bit = true;
> 
>   environment.systemPackages = [
>     pkgs.rocmPackages.rocm-smi
>     pkgs.rocmPackages.rocminfo
>   ];
> }
> ```
> 
> unconfigured.nix
> 
> ```
> {
>   config,
>   pkgs,
>   ...
> }: {
>   environment.systemPackages = with pkgs; [
>     # ...
>     blender-hip
>      # ...
>   ];
> }
> ```
> 
> ![image](https://private-user-images.githubusercontent.com/45698918/294722360-d5c000e6-989e-4263-9dc0-9fffbd18eee9.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MDQ1ODQzNTUsIm5iZiI6MTcwNDU4NDA1NSwicGF0aCI6Ii80NTY5ODkxOC8yOTQ3MjIzNjAtZDVjMDAwZTYtOTg5ZS00MjYzLTlkYzAtOWZmZmJkMThlZWU5LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDAxMDYlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwMTA2VDIzMzQxNVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWJhMjIyNDA2YjIwZjA5MGM3NmRiMzgxODgyODU2NTQwNWU1MThkMmY5NjBjMmM2NDExMTFjMWI2YWM3ZWRiZDcmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.FuSCoTvW8XiKU6QFOruf1gtlaq97Lu5oUNgnJZwqnOk)
> 
> Running it in the terminal seems to reveal this:
> 
> ```
> HIP hipInit: Invalid device
> ```

Is `hardware.opengl.enable` enabled?
