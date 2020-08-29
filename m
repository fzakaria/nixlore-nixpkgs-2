From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Sat, 29 Aug 2020 19:21:01 +0000
Message-ID: <96479.c683332048@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-683332048
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/dev/mapper/cryptroot` being a _device_ instead of a symlink is very confusing. No idea why that would be happening

From https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/7/html/logical_volume_manager_administration/udev_device_manager I deduce that `libdevmapper` can fall back to creating device nodes itself when `udev` support is disabled (which you do by setting `udev = null`) but that's only in `systemd`; not in `cryptsetup` package in general... so bit confused
