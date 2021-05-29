From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sat, 29 May 2021 18:09:03 +0000
Message-ID: <119856.c850875221@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-850875221
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a reminder:

> I'm definitely not an OCI expert. I basically started learning about their cloud offering less than 48 hours ago.

> > You will have to ensure that the _image capabilities_ only includes UEFI as the firmware type.
> 
> Can this manual configuration step be avoided after modifying the `--launch-mode PARAVIRTUALIZED` to `--launch-mode NATIVE`? IIRC, this should enable UEFI by default on x86, but I'm not sure what the behavior is for ARM-based instances. The reason I used PARAVIRTUALIZED for x86 is that BIOS is a requirement for custom images as mentioned in https://docs.oracle.com/en-us/iaas/Content/Compute/Tasks/importingcustomimagelinux.htm
> It seems that the current Oracle Linux image for AArch64 (Oracle-Linux-7.9-aarch64-2021.05.17-0) has its launch mode set to PARAVIRTUALIZED instead of NATIVE and its firmware set to UEFI though. If we want to automate setting UEFI as the preferred firmware, we can do so using Terraform (see [launch_options](https://registry.terraform.io/providers/hashicorp/oci/latest/docs/resources/core_image#launch_options)) or a python script that uses oci-sdk. I can't seem to find an option of `oci-cli` that allows me to customize the `LaunchOptions` of an image, even though the manpage of `oci compute image import --help` references `LaunchOptions`. I have opened an issue upstream: [oracle/oci-cli#416](https://github.com/oracle/oci-cli/issues/416)

As far as I understand OCI, the "Launch Mode" is distinct from "Firmware". And as the documentation indeed states, "BIOS" seemingly *needs* to be set for `x86_64-linux` (though I can't confirm).

Given the following link:

 - https://docs.oracle.com/en-us/iaas/Content/Compute/Tasks/configuringimagecapabilities.htm

I wonder if it's as simple as adding `--firmware UEFI_64`. But that's a total guess. 

> I think the default image of Oracle Linux on x86 uses UEFI-based images so we might want to try building UEFI-based images for both x86 and AArch64 to keep things simple.

It would be nice to see which shapes *actually run on UEFI*. I am betting that the documentation stating it **needs** to be legacy boot is plainly wrong.

> Unfortunately, my Free Trial has expired so I am not able to test out any new additions to the build script since the `custom-image-count` limit has been reverted to 0 after my trial ended.
> I will try to install NixOS on a system with the Oracle Linux image in-place for users that have a free account like mine using https://github.com/elitak/nixos-infect or something similar.

Oh what??? The custom images are not part of the free offer?? I wasn't finding any information about the pricing for those, like at all... This sucks :|

So I guess going with "infect" like systems will be better in the end. Unless the NixOS foundation somehow gets in touch with Oracle to get some kind of useful deal.
