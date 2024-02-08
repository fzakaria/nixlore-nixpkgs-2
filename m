From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use HIP/ROCM with Blender on a 5600G
Date: Thu, 08 Feb 2024 09:32:34 +0000
Message-ID: <200467.c1933680940@nixpkgs.nixlore.dev>
In-Reply-To: <200467@nixpkgs.nixlore.dev>
References: <200467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200467#issuecomment-1933680940
X-GitHub-Login: C0D3-M4513R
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
> ![image](https://private-user-images.githubusercontent.com/45698918/294722360-d5c000e6-989e-4263-9dc0-9fffbd18eee9.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MDczODQ1MDQsIm5iZiI6MTcwNzM4NDIwNCwicGF0aCI6Ii80NTY5ODkxOC8yOTQ3MjIzNjAtZDVjMDAwZTYtOTg5ZS00MjYzLTlkYzAtOWZmZmJkMThlZWU5LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDAyMDglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwMjA4VDA5MjMyNFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTViYTI4NmRiODVmMTlmNWUxMzJjZjI0YjU3NjhkMTM5Zjk0MjRiNWExZDExOGI5YjBhN2JlOTE0YzVmMjU3MzEmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.a_psqsV4L89BsB1Z0lMxcl7IsBzwid6tgszOaQmQooA)
> 
> Running it in the terminal seems to reveal this:
> 
> ```
> HIP hipInit: Invalid device
> ```

I'm running into the same issue with a AMD Radeon RX 6800. I also installed blender via system packages.
```
{pkgs,...}:
{
  #thanks to https://nixos.wiki/wiki/AMD_GPU
  boot.initrd.kernelModules = [ "amdgpu" ];
  services.xserver.videoDrivers = [ "amdgpu" ];
  hardware.opengl.extraPackages = with pkgs; [
    #glibc
    #amdvlk
    rocm-opencl-icd
    rocm-opencl-runtime
    rocmPackages.clr
    rocmPackages.clr.icd
  ];

  hardware.opengl.enable = true;
  hardware.opengl.driSupport = true;
  # For 32 bit applications
  hardware.opengl.driSupport32Bit = true;

  systemd.tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}"
  ];


  environment.systemPackages = with pkgs; [
    amdgpu_top
    glxinfo
    vulkan-tools
  ];
}
```

One thing I think is strange is the following:
```
[nix-shell:~/nixos]$ /opt/rocm/hip/bin/clinfo 
dlerror: libamdocl64.so: cannot open shared object file: No such file or directory
ERROR: clGetPlatformIDs(-1001)
```
`LD_LIBRARY_PATH=/nix/store/nkp83a0hxmyqlp0qkgzx4mdx3k3pmbba-clr-5.7.1/lib /opt/rocm/hip/bin/clinfo` outputs the expected output.
