From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm device name cleanup
Date: Fri, 03 Jul 2020 23:21:29 +0000
Message-ID: <92205.rc449718476@nixpkgs.nixlore.dev>
In-Reply-To: <92205.patch.e74755c42218@nixpkgs.nixlore.dev>
References: <92205@nixpkgs.nixlore.dev> <92205.patch.e74755c42218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92205#discussion_r449718476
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

Please reformat so that it's clearer what the arguments are, e.g.

```suggestion
  lookupDriveDeviceName = driveName: driveList: (
    findSingle
      (drive: drive.name == driveName)
      (throw "Drive ${driveName} not found")
      (throw "Multilple drives named ${driveName}")
      driveList
    ).device;
```

or

```suggestion
  lookupDriveDeviceName = driveName: driveList:
    let 
      drive = 
        findSingle
          (drive: drive.name == driveName)
          (throw "Drive ${driveName} not found")
          (throw "Multilple drives named ${driveName}")
          driveList;
    in
      drive.device;
```
