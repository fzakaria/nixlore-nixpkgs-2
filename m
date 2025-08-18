From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Mon, 18 Aug 2025 20:07:06 +0000
Message-ID: <250003.c3198258950@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-3198258950
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `fileSystems."/".options = [ "x-systemd.device-timeout=infinity"];`
> 
> Unfortunately this does not work for me on NixOS 25.05. I still get a timeout and panic (`You are in emergency mode ... Press enter to continue`) if the LUKS passphrase for the root is not unlocked within ~90 seconds. My rootfs is RAID 1 via ZFS on LUKS volumes, and I'm using `systemd-boot` for the ability to unlock LUKS via SSH.

> ```
>        error: The option `boot.initrd.systemd.settings' does not exist. Definition values:
>        - In `/etc/nixos/configuration.nix':
>            {
>              Manager = {
>                DefaultDeviceTimeoutSec = "infinity";
>              };
>            }
> ```

Sorry, this is for unstable. In 25.11 you can't do `boot.initrd.systemd.extraConfig` anymore. Use said deprecated attrset on 25.05
