From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sat, 29 May 2021 02:11:00 +0000
Message-ID: <119856.c850751436@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-850751436
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Expect to see some activity on your PR, since that announcement about their A1 instances.

On my end I worked out how to adapt this for those A1 instances

 - https://github.com/samueldr/nixpkgs/commits/feature/ocl-image-aarch64

(Look carefully at the commits, the tip adds a "bad" commit to work around an issue with RK3399... That one is not needed.)

I don't know if there's anything else that should be done here though. I'm *definitely not* an OCI expert. I basically started learning about their cloud offering less than 48 hours ago.

 * * *

### Some additional notes

You will have to ensure that the *image capabilities* only includes UEFI as the firmware type.

![image](https://user-images.githubusercontent.com/132835/120055099-e8e8c000-c001-11eb-9af6-482c0d92b4b1.png)

Otherwise the instances will invalidly use "BIOS", and will not boot. AFAICT it **requires** to be set on the image.

**This image will not build on A1 VMs!!!** This is because it requires `kvm`, and nested virtualization is not available.
