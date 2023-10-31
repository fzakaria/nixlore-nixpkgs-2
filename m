From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 31 Oct 2023 16:56:03 +0000
Message-ID: <256230.rc1377903129@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1377892573@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1377892573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1377903129
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
> @@ -0,0 +1,85 @@
> [...]
> +      '';
> +    };
> +    presets.cuda.enable = lib.mkEnableOption ''
> +      Expose CUDA drivers and GPUs to derivations marked with requiredSystemFeatures = [ "cuda" ]
> +    '';
> +    allowedPatterns = with lib.types;
> +      lib.mkOption rec {
> +        type = attrsOf patternType;

`patternType` is a type, it's an instance of `submodule` (in your example `Package` is an option)
