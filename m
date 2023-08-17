From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] win-qemu: remove
Date: Thu, 17 Aug 2023 06:53:04 +0000
Message-ID: <249608.c1681726847@nixpkgs.nixlore.dev>
In-Reply-To: <249608@nixpkgs.nixlore.dev>
References: <249608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249608#issuecomment-1681726847
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we maybe get rid of even more in `pkgs/applications/virtualization/driver`? `win-spice`?

Hello @ajs124 

Thanks for the review!

I investigated the virtualization driver packages in nixpkgs and I suggest this:

* Remove `win-signed-gplpv-drivers` package as it is now **unmaintained**:
  * Without real alternative because the Xen PV Drivers in `win-pvdrivers` are not signed
  * Xenproject further plans to release signed drivers, but in a future commercial offering
  * See https://help.univention.com/t/installing-signed-gplpv-drivers/21828

* Upgrade the `win-pvdrivers` package:
  * The source repository does not exist anymore and has been moved to xenproject website: https://xenproject.org/windows-pv-drivers/

* `win-spice` drivers are included in `win-virtio` (qlxwddm, vdagent) except the **usbdk driver**

We can do these changes in another pull-request.

What do you think?
