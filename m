From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 17 Oct 2023 12:38:31 +0000
Message-ID: <256230.rc1362046617@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.79a7186f1ce8@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.79a7186f1ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362046617
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -0,0 +1,83 @@
> [...]
> +      default = config.hardware.opengl.enable;
> +      description = ''
> +        Expose OpenGL drivers to derivations marked with requiredSystemFeatures = [ "opengl" ]
> +      '';
> +    };
> +    presets.cuda.enable = lib.mkEnableOption ''
> +      Expose CUDA drivers and GPUs to derivations marked with requiredSystemFeatures = [ "cuda" ]
> +    '';

These are just helpers so people don't have to write `allowedPatterns` manually. Should I move these to `hardware.opengl` and `hardware.nvidia` respectively?
