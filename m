From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sat, 29 May 2021 11:54:44 +0000
Message-ID: <119856.c850820488@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-850820488
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi!
> 
> Expect to see some activity on your PR, since that announcement about their A1 instances.

That's great news! Thank you for making me aware of their new ARM instances.

> On my end I worked out how to adapt this for those A1 instances
> 
>     * https://github.com/samueldr/nixpkgs/commits/feature/ocl-image-aarch64
Thanks! I'll add your commits to this PR.

> You will have to ensure that the _image capabilities_ only includes UEFI as the firmware type.

Can this manual configuration step be avoided after modifying the `--launch-mode PARAVIRTUALIZED` to `--launch-mode NATIVE`? IIRC, this should enable UEFI by default on x86, but I'm not sure what the behavior is for ARM-based instances. The reason I used PARAVIRTUALIZED for x86 is that BIOS is a requirement for custom images as mentioned in https://docs.oracle.com/en-us/iaas/Content/Compute/Tasks/importingcustomimagelinux.htm
It seems that the current Oracle Linux image for AArch64 (Oracle-Linux-7.9-aarch64-2021.05.17-0) has its launch mode set to PARAVIRTUALIZED instead of NATIVE and its firmware set to UEFI though. If we want to automate setting UEFI as the preferred firmware, we can do so using Terraform (see [launch_options](https://registry.terraform.io/providers/hashicorp/oci/latest/docs/resources/core_image#launch_options)) or a python script that uses oci-sdk. I can't seem to find an option of `oci-cli` that allows me to customize the `LaunchOptions` of an image, even though the manpage of `oci compute image import --help` references `LaunchOptions`. I have opened an issue upstream: oracle/oci-cli#416
I think the default image of Oracle Linux on x86 uses UEFI-based images so we might want to try building UEFI-based images for both x86 and AArch64 to keep things simple.

Unfortunately, my Free Trial has expired so I am not able to test out any new additions to the build script since the `custom-image-count` limit has been reverted to 0 after my trial ended.
I will try to install NixOS on a system with the Oracle Linux image in-place for users that have a free account like mine using https://github.com/elitak/nixos-infect or something similar.

Feel free to add/modify any commits as I have enabled edits by maintainers for this PR.
