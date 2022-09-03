From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Add cuda option
Date: Sat, 03 Sep 2022 18:31:19 +0000
Message-ID: <189321.rc962189347@nixpkgs.nixlore.dev>
In-Reply-To: <189321.patch.1cccf95b61af@nixpkgs.nixlore.dev>
References: <189321@nixpkgs.nixlore.dev> <189321.patch.1cccf95b61af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189321#discussion_r962189347
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -37,6 +37,22 @@ in
>      ];
>  
>    options = {
> +    hardware.nvidia.cuda.enable = lib.mkOption {
> +      type = types.bool;
> +      default = enabled;
> +      defaultText = literalExpression ''elem "nvidia" config.services.xserver.videoDrivers'';
> +      description = lib.mdDoc "Whether to enable cuda.";

I'm not sure I, as a user, would understand this text. "Enable CUDA" in which sense? From the rest of the diff I see that this option adds some particular version of cuda shared libraries (in addition to `libcuda.so`, the userspace driver) into `/run/opengl-driver/lib` but then I'm not sure which use-case this is meant to address
