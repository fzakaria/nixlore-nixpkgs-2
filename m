From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu-vm: Fix useBootLoader, remove `/boot` read-only restriction
Date: Sat, 04 Jul 2020 12:42:59 +0000
Message-ID: <92122.rc449770258@nixpkgs.nixlore.dev>
In-Reply-To: <92122.rc449744575@nixpkgs.nixlore.dev>
References: <92122@nixpkgs.nixlore.dev> <92122.rc449744575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92122#discussion_r449770258
X-GitHub-Login: nh2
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

Addressed in the PR that adds this: https://github.com/NixOS/nixpkgs/pull/92205#discussion_r449770139
