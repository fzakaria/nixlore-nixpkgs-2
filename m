From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu-vm: Fix useBootLoader, remove `/boot` read-only restriction
Date: Sat, 04 Jul 2020 06:18:51 +0000
Message-ID: <92122.rc449744575@nixpkgs.nixlore.dev>
In-Reply-To: <92122.patch.5b16d4c9ce16@nixpkgs.nixlore.dev>
References: <92122@nixpkgs.nixlore.dev> <92122.patch.5b16d4c9ce16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92122#discussion_r449744575
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -74,6 +80,20 @@ let
> [...]
> +      "/dev/sd${letter}"
> +    else
> +      "/dev/vd${letter}";
> +
> +  lookupDriveDeviceName = driveName: driveList:
> +    (findSingle (drive: drive.name == driveName)
> +    (throw "Drive ${driveName} not found")
> +    (throw "Multilple drives named ${driveName}") driveList).device;

```suggestion
    (throw "Multiple drives named ${driveName}") driveList).device;
```
