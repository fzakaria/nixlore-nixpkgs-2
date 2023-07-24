From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 00:28:44 +0000
Message-ID: <244737.c1647024268@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647024268
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was suggesting that you try it for a couple of boots just to get the more useful logs. The ordering of systemd-related events is very very important in this context and I expect journald to order those most correctly, especially if you're saying rsyslogd can't get the timestamps right.

As I said before in this issue, the ordering between events is correct in my logs. These log messages are sent by journald in the correct order to `/dev/kmsg`, which `rsyslogd` then copies to `/var/log/messages.log` in the same order.

However, I configured `rsyslogd` to ignore the `/dev/kmsg` timestamps due to an unrelated issue, so the timestamp that gets applied to these boot messages is the timestamp when `rsyslog` copied each individual message from `/dev/kmsg` to `/var/log/messages.log`, not the timestamp that was saved when the message was stored in `/dev/kmsg`.

So in this case, you cannot rely on the *elapsed time between events* in my logs (for those events that happen before `rsyslogd` starts), but you should be able to rely on how the messages are ordered between themselves.

I could try using `journald` if the elapsed time between events would be useful information to have.

> Your entire 2Kloc config isn't necessary, but the bits that have anything to do with initrd would be very important to this issue. Anything at all that affects the generation of initrd, the activation scripts, or the `postBootCommands` should pretty much cover anything we'd need to see to understand an initrd failure. Like if you have any `boot.initrd.{pre,post}{Mount,Device,LVM}Commands` style options, then consider that those don't work in systemd stage 1: #227633

Ok, let's see. I don't know exactly what affects the generation of initrd, but here are all the `boot.initrd.*` options that I have set in this system:

```Nix
     initrd = {
        availableKernelModules = [ "hid_apple" "hid_microsoft" "usbhid" "usb_storage" "uas" ];
      };
```
```Nix
   initrd = {
      availableKernelModules = [ "nvme" "ehci_pci" "ahci" "xhci_pci" "sd_mod" ];
      luks.devices = {
        root = {
          device = "/dev/disk/by-uuid/f112da17-15e3-4e34-a61c-d67a661c6a0e";
          allowDiscards = true;
          bypassWorkqueues = true;
        };
      };
      systemd = {
        contents = {
          "/etc/systemd/journald.conf".text = ''
            [Journal]
            Storage=persistent
            RateLimitInterval=0
            RateLimitBurst=0
            ReadKMsg=false
            ForwardToKMsg=true
            MaxLevelKMsg=debug
            Storage=none
          '';
        };
        enable = true;
      };
    };
```

I don't have any other `boot.initrd.*` options.

But I have `boot.tmp.cleanOnBoot = true`, not sure if it's relevant. Hopefully it's not deleting anything it shouldn't in stage1.

In this system I believe I only have one manually added activation script (the one I showed above), but I tried disabling it and the issue persisted.

I don't have any `boot.initrd.{pre,post}{Mount,Device,LVM}Commands`, `postBootCommands` or `powerUpCommands` in my config.

I don't think I have any patches in `nixpkgs/nixos` that could be related to these issues, except for the patches you provided in #227208 (including the `cryptsetup` dependency, which I haven't reverted yet).

... that is, unless the Network Manager services are started in initrd, which I don't think is the case?

I'm not aware of anything else in my system that could be relevant to this issue or #245089...
