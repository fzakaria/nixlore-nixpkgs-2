From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Sun, 03 Jul 2022 20:02:40 +0000
Message-ID: <165188.rc912531057@nixpkgs.nixlore.dev>
In-Reply-To: <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev> <165188.patch.458c1628ee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#discussion_r912531057
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -139,9 +142,54 @@ in
> [...]
> +        for offloading programs to an nvidia device. To work, should have also enabled
> +        <option>hardware.nvidia.prime.offload.enable</option> or <option>hardware.nvidia.prime.reverse_sync.enable</option>
> +
> +        Example usage `nvidia-offload sauerbraten_client`
> +      '';
> +    };
> +
> +    hardware.nvidia.prime.reverse_sync.enable = mkOption {

We generally prefer `camelCase` instead of `snake_case` for options:

```suggestion
    hardware.nvidia.prime.reverseSync.enable = mkOption {
```
