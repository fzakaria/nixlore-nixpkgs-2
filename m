From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Sun, 03 Jul 2022 20:00:47 +0000
Message-ID: <165188.rc912530852@nixpkgs.nixlore.dev>
In-Reply-To: <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev> <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#discussion_r912530852
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -330,7 +400,16 @@ in
> [...]
> +      ++ optionals nvidiaPersistencedEnabled [ nvidia_x11.persistenced ]
> +      ++ optionals offloadCfg.enableOffloadCmd [
> +        (pkgs.writeShellScriptBin "nvidia-offload" ''
> +          export __NV_PRIME_RENDER_OFFLOAD=1
> +          export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
> +          export __GLX_VENDOR_LIBRARY_NAME=nvidia
> +          export __VK_LAYER_NV_optimus=NVIDIA_only
> +          exec -a "$0" "$@"

```suggestion
          exec "$@"
```

See: https://github.com/NixOS/nixos-hardware/pull/427
