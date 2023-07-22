From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Sat, 22 Jul 2023 19:10:32 +0000
Message-ID: <244737.c1646652958@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1646652958
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On this system, I am not using `boot.postBootCommands` or `powerManagement.powerUpCommands` but I was using this activation script:
```Nix
   activationScripts = {
      termpoweroff = lib.stringAfter [ "etc" "specialfs" "var" "usrbinenv" "udevd" "hostname" "domain" "nix" "users" "groups" "binsh" "stdio" ] ''
        for i in $(seq 0 256); do
          ${pkgs.utillinux}/bin/setterm --blank=5 --powerdown=1 --term linux >> /dev/tty$i
        done
      '';
    };
```
I tried disabling this activation script and it sems to have solved the `/run/wrappers` mounting issue but it somehow introduced different, perhaps even more serious problems when booting:

![IMG_20230722_195541](https://github.com/NixOS/nixpkgs/assets/138138196/b5912908-dff3-4731-ad09-6f305d8063ff)

Apparently, I couldn't even login as root.

It's quite baffling how removing the activation script can cause these problems, so I'm now wondering if it was just a coincidence and in fact it's an unrelated problem.

But when I pressed `<Enter>`, the boot process seemed to continue fine and `/run/wrappers` was even mounted automatically.

Unfortunately, I have disabled `journald`'s normal operation. Instead, I configured `journald` to forward messages to `/dev/kmsg`  (for which I have greatly increased its buffer size) and any such messages during boot should make it to my log files when rsyslog starts, but for some reason I don't usually see many NixOS stage1-related messages in my logs, including any error messages related to this boot failure.

That said, I don't know whether my `journald` configuration settings are being properly set when using systemd in initrd.
