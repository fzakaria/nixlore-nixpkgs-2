From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpmcore: patch trustedprefixes
Date: Mon, 07 Nov 2022 22:15:50 +0000
Message-ID: <191822.c1306299356@nixpkgs.nixlore.dev>
In-Reply-To: <191822@nixpkgs.nixlore.dev>
References: <191822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191822#issuecomment-1306299356
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt
> @oxalica Please review so we can get this in. We need to know if the installer ISO works rather sooner than later.

IMO adding any `/nix/store` is kind of worrying. But I'm assuming this implies your approval.

---

I tested in QEMU. `partitionmanager` now is able to create partition table or format partitions. But it fails with following messages when creating a new partition, even with "unformatted" type. I'm able to create the partition manually using `sudo sfdisk /dev/sda`.

```
Create a new partition (198.00 MiB, unformatted) on ‘/dev/sda’ 
Job: Create new partition on device ‘/dev/sda’ 
Command: sfdisk --force --append /dev/sda 

Failed to add partition ‘New Partition’ to device ‘/dev/sda’. 

Failed to add partition ‘New Partition’ to device ‘/dev/sda’. 
Create new partition on device ‘/dev/sda’: Error
Create a new partition (198.00 MiB, unformatted) on ‘/dev/sda’: Error
```
