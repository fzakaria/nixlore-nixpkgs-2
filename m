From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhantek6022: init at 3.1.1
Date: Wed, 22 Jul 2020 10:28:03 +0000
Message-ID: <93613.rc458693859@nixpkgs.nixlore.dev>
In-Reply-To: <93613.r453190958@nixpkgs.nixlore.dev>
References: <93613@nixpkgs.nixlore.dev> <93613.r453190958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93613#discussion_r458693859
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openhantek6022/udev-rules.patch b/pkgs/applications/science/electronics/openhantek6022/udev-rules.patch
> @@ -0,0 +1,28 @@
> [...]
> +index 77b34b8..e91ea0e 100644
> +--- a/utils/udev_rules/60-hantek.rules
> ++++ b/utils/udev_rules/60-hantek.rules
> +@@ -1,16 +1,16 @@
> + # rules for OpenHantek6022 (DSO program) as well as Hankek6022API (python tools)
> + 
> + # Hantek DSO-6022BE, without FW, with FW
> +-SUBSYSTEM=="usb", ACTION=="add", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="04b4", ATTRS{idProduct}=="6022", TAG+="uaccess", TAG+="udev-acl"

Any reason not to rely on `uaccess`? `systemd-logind` should automatically give the user the right permissions when they are logged in. Did you check why it doesn't work?

Also, these simple replacements are better done with `substituteInPlace`. Then the patch does not have to be updated when new devices are added.
