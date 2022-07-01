From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Veloren Vulkan launch error
Date: Fri, 01 Jul 2022 15:37:49 +0000
Message-ID: <166101.c1172472088@nixpkgs.nixlore.dev>
In-Reply-To: <166101@nixpkgs.nixlore.dev>
References: <166101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166101#issuecomment-1172472088
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems Airshipper & Veloren works fine for me (although Veloren doesn't launch with Wayland, which is weird). The configuration related to graphics I have are:
> 
> ```nix
> {
>   boot.initrd.kernelModules = ["amdgpu"];
>   hardware = {
>     opengl = {
>       driSupport = true;
>       driSupport32Bit = true;
>       enable = true;
>       extraPackages = with pkgs; [amdvlk libvdpau-va-gl vaapiVdpau libva vulkan-loader];
>       extraPackages32 = with pkgs.pkgsi686Linux;
>         [libvdpau-va-gl vaapiVdpau libva vulkan-loader] ++ [pkgs.driversi686Linux.amdvlk];
>     };
>   };
>   services.xserver.videoDrivers = ["amdgpu"];
> }
> ```
> 
> I have a Ryzen 3 2200g APU so my GPU is just a Vega 8. Could you also post your config related to these, and maybe try mine? FYI this never broke for me, and I never changed my GPU configuration, so I'm not sure how it would regress from 21.11 to 22.05.
> 
> vulkaninfo output

I tried your configuration. It didn't fix the error.
