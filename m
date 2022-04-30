From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 30 Apr 2022 15:46:17 +0000
Message-ID: <169966.c1114009061@nixpkgs.nixlore.dev>
In-Reply-To: <169966@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#issuecomment-1114009061
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And finally, I have pinpointed the issue regarding the mandatory reboot. So, when you run `systemctl status vmware-networks.service`, you see that modprobe is looking for the modules at `/run/booted-system` instead of `/run/current-system` (where the modules are located):

```console
Apr 28 13:46:06 eyjafjallajokull modprobe[510265]: modprobe: FATAL: Module vmnet not found in directory /run/booted-system/kernel-modules/lib/modules/5.15.34
```

~~If there is a way to patch this, then I think the package would be fine by itself. If not, I don't think there is anything that can be done, mostly because this is proprietary stuff. Maybe add a warning to the zenity window you created.~~

**UPDATE**: It seems your module is not the only one with this issue. I've found #56040, which seems more of a kmod issue instead of VMWare. No actions need to be taken from your side.
