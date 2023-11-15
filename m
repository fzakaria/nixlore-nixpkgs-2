From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Wed, 15 Nov 2023 22:00:53 +0000
Message-ID: <256324.rc1394874590@nixpkgs.nixlore.dev>
In-Reply-To: <256324.patch.8e800cedaf24@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.patch.8e800cedaf24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1394874590
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
> @@ -0,0 +1,318 @@
> [...]
> +      hostIsAarch64 = hostPlatform.isAarch64;
> +    in
> +      trivial.throwIfNot
> +      (anyJetsons -> (allJetsons && hostIsAarch64))
> +      ''
> +        Jetson devices cannot be targeted with non-Jetson devices. Additionally, they require hostPlatform to be aarch64.
> +        You requested ${builtins.toJSON cudaCapabilities} for host platform ${hostPlatform.system}.
> +        Exactly one of the following must be true:

```bash
❯ nix eval github:ConnorBaker/nixpkgs/feat/cuda-redist-multiple-arch#legacyPackages.aarch64-linux.cudaPackages.cuda_compat.src
error:
       … in the left operand of the update (//) operator
...

       error: Jetson devices cannot be targeted with non-Jetson devices. Additionally, they require hostPlatform to be aarch64.
       You requested ["6.0","6.1","6.2","7.0","7.2","7.5","8.0","8.6","8.7","8.9","9.0"] for host platform aarch64-linux.
       Exactly one of the following must be true:
       - All CUDA capabilities belong to Jetson devices (false) and the hostPlatform is aarch64 (true).
       - No CUDA capabilities belong to Jetson devices (false).
       See /nix/store/a2gma4qnjx9xg59cq45q8987cx2j0am7-gpus.nix for a list of architectures supported by this version of Nixpkgs.
```
