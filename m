From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: fix /dev/nvidia* devices minors
Date: Thu, 28 Apr 2022 02:37:33 +0000
Message-ID: <170695.c1111678005@nixpkgs.nixlore.dev>
In-Reply-To: <170695@nixpkgs.nixlore.dev>
References: <170695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170695#issuecomment-1111678005
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied this patch on an AMD + nvidia laptop. Not seeing any difference in behavior, nvidia-smi was already working prior to applying the patch.

I don't have an intel + nvidia laptop to test with.

Having a look at what some other distros do for comparison, Ubuntu uses https://github.com/NVIDIA/ubuntu-packaging-nvidia-driver/blob/main/debian/device-create/ub-device-create.c`with these udev rules https://github.com/NVIDIA/ubuntu-packaging-nvidia-driver/blob/main/debian/71-nvidia.rules
