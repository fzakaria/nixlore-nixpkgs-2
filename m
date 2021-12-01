From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Wed, 01 Dec 2021 20:49:49 +0000
Message-ID: <102512.rc760559872@nixpkgs.nixlore.dev>
In-Reply-To: <102512.rc757916016@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.rc757916016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r760559872
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/decklink.nix b/nixos/modules/hardware/decklink.nix
> @@ -0,0 +1,17 @@
> [...]
> +in
> +{
> +  options.hardware.decklink.enable = mkEnableOption "hardware support for the Blackmagic Design Decklink audio/video interfaces";
> +
> +  config = mkIf cfg.enable {
> +    boot.kernelModules = [ "blackmagic" "blackmagic-io" "snd_blackmagic-io" ];
> +    boot.extraModulePackages = [ kernelPackages.decklink ];
> +    systemd.packages = [ pkgs.blackmagicDesktopVideo ];

It seem not to work yet.
```
[root@gaming:~]# lspci | grep Blackmagic
05:00.0 Multimedia video controller: Blackmagic Design Intensity Pro 4K
(this did work without the driver)
[root@gaming:~]# lsmod | grep blackmagic

[root@gaming:~]# systemctl status DecklinkVideoHelper
Unit DecklinkVideoHelper.service could not be found.
```

I do not see `DesktopVideoHelper.service` in `/var/run/current-system/sw/lib/systemd/system`:

```
[root@gaming:~]# ll /var/run/current-system/sw/lib/systemd/system | grep DesktopVideoHelper

```

I see the kernel modules in `/var/run/current-system/kernel-modules/lib/modules/5.10.81/extra/`:

```
[root@gaming:~]# ll /nix/store/x71rnsfknvga3hb7rhg3j889a0wc1cvn-nixos-system-gaming-22.05.git.aa691f07224/kernel-modules/lib/modules/5.10.81/extra/
total 1080
-r--r--r-- 1 root root 621372 Jan  1  1970 blackmagic-io.ko.xz
-r--r--r-- 1 root root 402860 Jan  1  1970 blackmagic.ko.xz
-r--r--r-- 1 root root  73992 Jan  1  1970 snd_blackmagic-io.ko.xz
```
